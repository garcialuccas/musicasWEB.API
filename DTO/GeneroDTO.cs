using System.ComponentModel.DataAnnotations;

namespace musicasWEB.API.DTO
{
    public class GeneroDTO
    {
        [Required]
        [StringLength(100)]
        public string Nome { get; set; } = string.Empty;

        public IFormFile ArquivoImagem { get; set; }

        public string FotoGenero { get; set; }

        public IEnumerable<ValidationResult> Validate(ValidationContext validationContext)
        {
            if (ArquivoImagem is not null && !string.IsNullOrWhiteSpace(FotoGenero))
            {
                yield return new ValidationResult("Envie ArquivoImagem ou ImagemCapa, não os dois", new[] { nameof(ArquivoImagem), nameof(FotoGenero) });
            }
        }
    }
}
