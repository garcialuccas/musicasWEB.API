using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using Microsoft.EntityFrameworkCore;
using musicasWEB.API.DTO;
using musicasWEB.API.Interfaces;
using musicasWEB.API.Models;
using musicasWEB.API.Services;

namespace musicasWEB.API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class GeneroController : ControllerBase
    {

        private readonly IGenericsRepository<Genero> _repository;
        private readonly IImagemService _imageService;

        public GeneroController(IGenericsRepository<Genero> repository, IImagemService imageService)
        {
            _repository = repository;
            _imageService = imageService;
        }

        [HttpPost]
        public async Task<IActionResult> cadastrar([FromForm] GeneroDTO dto)
        {
            if (dto.ArquivoImagem is not null && !_imageService.IsConfigured)
            {
                return Problem("Configure as credenciais do Cloudinary para enviar imagens.", statusCode: 503);
            }

            string? novaUrl = null;

            try
            {
                if (dto.ArquivoImagem is not null)
                {
                    novaUrl = await _imageService.UploadImageAsync(dto.ArquivoImagem, ImageFolder.Musicas);
                }
            }
            catch (ArgumentException erro) { return BadRequest(erro.Message); }
            catch (HttpRequestException) { return Problem("Falha ao enviar foto ao Clodinary.", statusCode: 502); }

            var g = new Genero { Nome = dto.Nome, FotoGenero = novaUrl ?? (string.IsNullOrWhiteSpace(dto.FotoGenero) ? null : dto.FotoGenero) };
            try
            {
                await _repository.cadastrar(g);
            }
            catch (DbUpdateException erro) when (erro.GetBaseException() is SqlException { Number: 2601 or 2627 })
            {
                return Conflict("Já existe um gênero com esse nome.");
            }

            return CreatedAtAction(nameof(buscarPorId), new { id = g.IdGenero });
        }

        [HttpGet("{id:Guid}")]
        public async Task<IActionResult> buscarPorId(Guid id)
        {
            var g = await _repository.buscarPorId(id);
            return g is null ? NotFound() : Ok(g);
        }

        [HttpGet]
        public async Task<IActionResult> listar() => Ok(await _repository.listar());

        [HttpPut("{id:Guid}")]
        public async Task<IActionResult> atualizar(Guid id, [FromForm] GeneroDTO dto)
        {
            var g = await _repository.buscarPorId(id);
            if (g is null) return NotFound();

            if (dto.ArquivoImagem is not null && !_imageService.IsConfigured)
            {
                return Problem("Configure as credenciais do Cloudinary para enviar imagens.", statusCode: 503);
            }

            string? novaUrl = null;

            try
            {
                if (dto.ArquivoImagem is not null)
                {
                    novaUrl = await _imageService.UploadImageAsync(dto.ArquivoImagem, ImageFolder.Musicas);
                }
            }
            catch (ArgumentException erro) { return BadRequest(erro.Message); }
            catch (HttpRequestException) { return Problem("Falha ao enviar foto ao Cloudinary.", statusCode: 502); }

            var fotoAtualizada = novaUrl ?? (string.IsNullOrWhiteSpace(dto.FotoGenero) ? g.FotoGenero : dto.FotoGenero);

            try
            {
                _repository.atualizar(id, new Genero
                {
                    Nome = dto.Nome ?? g.Nome,
                    FotoGenero = fotoAtualizada
                });
            }
            catch (DbUpdateException erro) when (erro.GetBaseException() is SqlException { Number: 2601 or 2627 })
            {
                return Conflict("Já existe um gênero com esse nome.");
            }

            return NoContent();
        }

        [HttpDelete("{id:Guid}")]
        public async Task<IActionResult> excluir(Guid id)
        {
            if (await _repository.buscarPorId(id) is null) return NotFound();
            await _repository.deletar(id);
            return NoContent();
        }
    }
}
