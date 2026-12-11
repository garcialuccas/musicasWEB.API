using System.ComponentModel.DataAnnotations.Schema;
using Microsoft.AspNetCore.Http.HttpResults;
using Microsoft.EntityFrameworkCore;
using musicasWEB.API.Data;
using musicasWEB.API.Interfaces;
using musicasWEB.API.Models;

namespace musicasWEB.API.Repositories
{
    public class Classe
    {
        [NotMapped]
        public virtual Guid Id { get; set; }

        [NotMapped]
        public virtual string? Nome { get; set; }
    }

    public class GenericsRepository<T> : IGenericsRepository<T> where T : Classe
    {
        private readonly MusicaContext _context;
        private readonly DbSet<T> _dbSet;

        public GenericsRepository(MusicaContext context)
        {
            _context = context;
            _dbSet = _context.Set<T>();
        }

        public async Task atualizar(Guid id, T entity)
        {
            var objetoBanco = await _dbSet.FindAsync(id);

            if (objetoBanco == null)
                throw new Exception("Objeto não encontrado.");


            var entry = _context.Entry(objetoBanco);
            var keyNames = entry.Metadata.FindPrimaryKey()!
                .Properties
                .Select(p => p.Name);

            foreach (var property in entry.CurrentValues.Properties)
            {
                if (keyNames.Contains(property.Name))
                    continue;

                var newValue = typeof(T).GetProperty(property.Name)?.GetValue(entity);
                entry.CurrentValues[property] = newValue;
            }

            // Garante que a chave primária original (IdArtista, IdAlbum, etc.) não seja sobrescrita por Guid.Empty
            var pkName = entry.Metadata.FindPrimaryKey()?.Properties.FirstOrDefault()?.Name;
            if (pkName != null)
            {
                entry.Property(pkName).CurrentValue = id;
                entry.Property(pkName).IsModified = false;
            }

            await _context.SaveChangesAsync();
        }

        public async Task<T?> buscarPorId(Guid id)
        {
            var entityType = _context.Model.FindEntityType(typeof(T));
            var pkName = entityType?.FindPrimaryKey()?.Properties.FirstOrDefault()?.Name;

            if (pkName == null)
                return null;

            IQueryable<T> query = _dbSet.AsNoTracking();

            if (entityType != null)
            {
                // Carrega apenas relacionamentos diretos (FKs), evitando trazer listas gigantes ou ciclos JSON
                foreach (var navigation in entityType.GetNavigations().Where(n => !n.IsCollection))
                {
                    query = query.Include(navigation.Name);
                }
            }

            return await query.FirstOrDefaultAsync(e => EF.Property<Guid>(e, pkName) == id);
        }

        public async Task<Album> ListaDeMusica(Guid id)
        {
            var buscaId = await _context.Album.Include(x => x.Musica).FirstOrDefaultAsync(x => x.IdAlbum == id);

            if (buscaId == null)
            {
                return new Album();
            }

            return buscaId;
        }

        public async Task<List<Musica>> ListaMusicaAlbum(Guid id)
        {
            var busca = await _context.Musica.Where(m => m.IdArtista == id).Include(m => m.IdAlbumNavigation).AsNoTracking().ToListAsync();

            if (busca == null) return null;

            return busca;
        }

        public async Task cadastrar(T entity)
        {
            await _dbSet.AddAsync(entity);
            await _context.SaveChangesAsync();
        }

        public async Task deletar(Guid id)
        {
            var objetoBanco = await _dbSet.FindAsync(id);

            if (objetoBanco == null)
                throw new Exception("Objeto não encontrado.");

            _dbSet.Remove(objetoBanco);
            await _context.SaveChangesAsync();
        }

        public async Task<IEnumerable<T>> listar()
        {
            return await _dbSet.ToListAsync();
        }

        public async Task<List<Avaliacao>> listarAvaliacoesMusica(Guid id)
        {
            return await _context.Avaliacao.Where(x => x.IdMusica == id).Include(x => x.IdUsuarioNavigation).ToListAsync();
        }

        public async Task<(List<T> lista, int total)> listarPaginado(int pagina = 1, int tamanhoPagina = 10, string? busca = null)
        {
            if (pagina < 1) pagina = 1;
            if (tamanhoPagina < 1) tamanhoPagina = 10;

            var query = _dbSet.AsNoTracking().AsQueryable();
            var entityType = _context.Model.FindEntityType(typeof(T));
            var temNome = entityType?.FindProperty("Nome") != null;
            var pkName = entityType?.FindPrimaryKey()?.Properties.FirstOrDefault()?.Name;

            if (!string.IsNullOrWhiteSpace(busca) && temNome)
            {
                query = query.Where(i => EF.Property<string>(i, "Nome").Contains(busca));
            }

            int total = await query.CountAsync();

            if (temNome && pkName != null)
            {
                query = query
                    .OrderBy(i => EF.Property<string>(i, "Nome"))
                    .ThenBy(i => EF.Property<Guid>(i, pkName));
            }
            else if (pkName != null)
            {
                query = query.OrderBy(i => EF.Property<Guid>(i, pkName));
            }

            if (typeof(T) == typeof(Musica))
            {
                query = query.Include("IdAlbumNavigation").Include("IdArtistaNavigation");
            }

            var items = await query
                .Skip((pagina - 1) * tamanhoPagina)
                .Take(tamanhoPagina)
                .ToListAsync();

            return (items, total);
        }
    }
}