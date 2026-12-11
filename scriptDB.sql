USE [master]
GO

IF DB_ID('MusicasDB') IS NOT NULL
BEGIN
    ALTER DATABASE [MusicasDB] SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE [MusicasDB];
END
GO

CREATE DATABASE [MusicasDB]
GO

USE [MusicasDB]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- ============================================================================
-- CRIAÇÃO DAS TABELAS E CONSTRAINTS
-- ============================================================================
CREATE TABLE [dbo].[Artista](
	[idArtista] [uniqueidentifier] NOT NULL DEFAULT (newid()),
	[nome] [varchar](100) NOT NULL,
	[biografia] [varchar](max) NULL,
	[imagemPerfil] [varchar](max) NULL,
	PRIMARY KEY CLUSTERED ([idArtista] ASC)
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[Genero](
	[idGenero] [uniqueidentifier] NOT NULL DEFAULT (newid()),
	[nome] [varchar](100) NOT NULL UNIQUE,
	[fotoGenero] [varchar](max) NULL,
	PRIMARY KEY CLUSTERED ([idGenero] ASC)
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[Album](
	[idAlbum] [uniqueidentifier] NOT NULL DEFAULT (newid()),
	[nome] [varchar](100) NOT NULL,
	[duracaoTotal] [int] NOT NULL CHECK ([duracaoTotal] > 0),
	[dataLancamento] [date] NULL,
	[imagemCapa] [varchar](max) NULL,
	[idArtista] [uniqueidentifier] NULL FOREIGN KEY REFERENCES [dbo].[Artista]([idArtista]),
	PRIMARY KEY CLUSTERED ([idAlbum] ASC)
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[Musica](
	[idMusica] [uniqueidentifier] NOT NULL DEFAULT (newid()),
	[nome] [varchar](100) NOT NULL,
	[duracao] [int] NOT NULL CHECK ([duracao] > 0),
	[letra] [varchar](max) NULL,
	[imagemCapa] [varchar](max) NULL,
	[dataLancamento] [date] NULL,
	[idAlbum] [uniqueidentifier] NULL FOREIGN KEY REFERENCES [dbo].[Album]([idAlbum]),
	[idArtista] [uniqueidentifier] NOT NULL FOREIGN KEY REFERENCES [dbo].[Artista]([idArtista]),
	[idGenero] [uniqueidentifier] NULL FOREIGN KEY REFERENCES [dbo].[Genero]([idGenero]),
	[linkMusica] [varchar](max) NULL,
	PRIMARY KEY CLUSTERED ([idMusica] ASC)
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[Usuario](
	[idUsuario] [uniqueidentifier] NOT NULL DEFAULT (newid()),
	[nome] [varchar](100) NOT NULL,
	[email] [varchar](100) NOT NULL UNIQUE,
	[senha] [varchar](255) NOT NULL,
	[tipoUsuario] [varchar](20) NOT NULL CHECK ([tipoUsuario] = 'usuario' OR [tipoUsuario] = 'admin'),
	[ativo] [bit] NOT NULL DEFAULT ((1)),
	PRIMARY KEY CLUSTERED ([idUsuario] ASC)
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Avaliacao](
	[idAvaliacao] [uniqueidentifier] NOT NULL DEFAULT (newid()),
	[idUsuario] [uniqueidentifier] NOT NULL FOREIGN KEY REFERENCES [dbo].[Usuario]([idUsuario]),
	[idMusica] [uniqueidentifier] NOT NULL FOREIGN KEY REFERENCES [dbo].[Musica]([idMusica]),
	[nota] [float] NOT NULL CHECK ([nota] >= 0 AND [nota] <= 5),
	[comentario] [varchar](max) NULL,
	PRIMARY KEY CLUSTERED ([idAvaliacao] ASC)
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

-- ============================================================================
-- 1. GENERO
-- ============================================================================
INSERT INTO [dbo].[Genero] ([idGenero], [nome], [fotoGenero]) VALUES
(N'41d29c58-5739-4b5a-8bfb-4fd2ad051c27', N'Rock',         N'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/95/fd/b9/95fdb9b2-6d2b-92a6-97f2-51c1a6d77f1a/00602527874609.rgb.jpg/600x600bb.jpg'),
(N'24bae641-2cfa-47d9-b22a-8b3bbe042f69', N'Gospel',       N'https://cdn-images.dzcdn.net/images/cover/2cffc5c9c2f5a37345d0dc1766bdc93a/0x1900-000000-80-0-0.jpg'),
(N'8a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d', N'Instrumental', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10');
GO

-- ============================================================================
-- 2. ARTISTA
-- ============================================================================
INSERT INTO [dbo].[Artista] ([idArtista], [nome], [biografia], [imagemPerfil]) VALUES
(N'c2991ce1-4e6a-4f10-8386-b60883c9d25a', N'Nirvana',          N'Banda americana de rock grunge formada em Aberdeen, Washington, em 1987, por Kurt Cobain e Krist Novoselic, consolidada mundialmente com Dave Grohl na bateria.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSbxMSsqZpAlgV0cwNNzMdtCb4Vu9OUtiHTK7-Gohyn5l_FqHClD&s=10'),
(N'a1b2c3d4-1111-4222-8333-111111111111', N'Rodolfo Abrantes', N'Cantor, compositor e multi-instrumentista brasileiro. Ex-vocalista dos Raimundos, seguiu carreira solo dedicada ao rock cristão e à música de adoração.', N'https://cdn-images.dzcdn.net/images/cover/2cffc5c9c2f5a37345d0dc1766bdc93a/0x1900-000000-80-0-0.jpg'),
(N'a1b2c3d4-2222-4333-8444-222222222222', N'Mateus Asato',     N'Guitarrista brasileiro natural de Campo Grande (MS), reconhecido internacionalmente por sua técnica expressiva que combina neo-soul, rock instrumental e pop.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10');
GO

-- ============================================================================
-- 3. ALBUM
-- ============================================================================
INSERT INTO [dbo].[Album] ([idAlbum], [nome], [duracaoTotal], [dataLancamento], [imagemCapa], [idArtista]) VALUES
(N'c87f8def-e8df-49c7-ad61-fc24b9f9a642', N'Nevermind',                   49, CAST(N'1991-09-24' AS Date), N'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/95/fd/b9/95fdb9b2-6d2b-92a6-97f2-51c1a6d77f1a/00602527874609.rgb.jpg/600x600bb.jpg', N'c2991ce1-4e6a-4f10-8386-b60883c9d25a'),
(N'b1b2c3d4-1111-4222-8333-111111111111', N'Rompendo a Barreira do Tempo',64, CAST(N'2012-11-01' AS Date), N'https://cdn-images.dzcdn.net/images/cover/2cffc5c9c2f5a37345d0dc1766bdc93a/0x1900-000000-80-0-0.jpg', N'a1b2c3d4-1111-4222-8333-111111111111'),
(N'b1b2c3d4-2222-4333-8444-222222222222', N'MA',                          46, CAST(N'2020-08-14' AS Date), N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10', N'a1b2c3d4-2222-4333-8444-222222222222');
GO

-- ============================================================================
-- 4. MUSICA — 41 FAIXAS DOS 3 ÁLBUNS (TODAS COM PREVIEW OFICIAL)
-- ============================================================================
INSERT INTO [dbo].[Musica] ([idMusica], [nome], [duracao], [letra], [imagemCapa], [dataLancamento], [idAlbum], [idArtista], [idGenero], [linkMusica]) VALUES
-- ----------------------------------------------------------------------------
-- ÁLBUM 1: Nevermind - Nirvana (13 faixas)
-- ----------------------------------------------------------------------------
(N'13e27f8e-06b3-40d6-8980-a634b3f911ab', N'Smells Like Teen Spirit', 301, N'Faixa 01 do álbum Nevermind — Nirvana.', N'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/95/fd/b9/95fdb9b2-6d2b-92a6-97f2-51c1a6d77f1a/00602527874609.rgb.jpg/600x600bb.jpg', CAST(N'1991-09-24' AS Date), N'c87f8def-e8df-49c7-ad61-fc24b9f9a642', N'c2991ce1-4e6a-4f10-8386-b60883c9d25a', N'41d29c58-5739-4b5a-8bfb-4fd2ad051c27', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/65/49/4e/65494e02-b6d3-26d8-6b0c-9bd98dcf4d5d/mzaf_7665413316386155700.plus.aac.p.m4a'),
(N'c1b2c3d4-1111-4222-8333-000000000002', N'In Bloom',                255, N'Faixa 02 do álbum Nevermind — Nirvana.', N'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/95/fd/b9/95fdb9b2-6d2b-92a6-97f2-51c1a6d77f1a/00602527874609.rgb.jpg/600x600bb.jpg', CAST(N'1991-09-24' AS Date), N'c87f8def-e8df-49c7-ad61-fc24b9f9a642', N'c2991ce1-4e6a-4f10-8386-b60883c9d25a', N'41d29c58-5739-4b5a-8bfb-4fd2ad051c27', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/88/ca/8a/88ca8a9f-831c-b455-fdaa-f24e7bbe84f8/mzaf_7200097641492539486.plus.aac.p.m4a'),
(N'c1b2c3d4-1111-4222-8333-000000000003', N'Come As You Are',         219, N'Faixa 03 do álbum Nevermind — Nirvana.', N'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/95/fd/b9/95fdb9b2-6d2b-92a6-97f2-51c1a6d77f1a/00602527874609.rgb.jpg/600x600bb.jpg', CAST(N'1991-09-24' AS Date), N'c87f8def-e8df-49c7-ad61-fc24b9f9a642', N'c2991ce1-4e6a-4f10-8386-b60883c9d25a', N'41d29c58-5739-4b5a-8bfb-4fd2ad051c27', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/88/55/17/88551793-f12c-c809-2657-bea5256c7aa0/mzaf_4166033993768096448.plus.aac.p.m4a'),
(N'c1b2c3d4-1111-4222-8333-000000000004', N'Breed',                   184, N'Faixa 04 do álbum Nevermind — Nirvana.', N'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/95/fd/b9/95fdb9b2-6d2b-92a6-97f2-51c1a6d77f1a/00602527874609.rgb.jpg/600x600bb.jpg', CAST(N'1991-09-24' AS Date), N'c87f8def-e8df-49c7-ad61-fc24b9f9a642', N'c2991ce1-4e6a-4f10-8386-b60883c9d25a', N'41d29c58-5739-4b5a-8bfb-4fd2ad051c27', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/56/50/66/56506651-6799-6452-fe7c-5461d388b71c/mzaf_640409494128433896.plus.aac.p.m4a'),
(N'c1b2c3d4-1111-4222-8333-000000000005', N'Lithium',                 257, N'Faixa 05 do álbum Nevermind — Nirvana.', N'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/95/fd/b9/95fdb9b2-6d2b-92a6-97f2-51c1a6d77f1a/00602527874609.rgb.jpg/600x600bb.jpg', CAST(N'1991-09-24' AS Date), N'c87f8def-e8df-49c7-ad61-fc24b9f9a642', N'c2991ce1-4e6a-4f10-8386-b60883c9d25a', N'41d29c58-5739-4b5a-8bfb-4fd2ad051c27', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/10/26/3a/10263abf-e10b-1b19-282f-2cfe1e160bb0/mzaf_13537127778296504562.plus.aac.p.m4a'),
(N'c1b2c3d4-1111-4222-8333-000000000006', N'Polly',                   177, N'Faixa 06 do álbum Nevermind — Nirvana.', N'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/95/fd/b9/95fdb9b2-6d2b-92a6-97f2-51c1a6d77f1a/00602527874609.rgb.jpg/600x600bb.jpg', CAST(N'1991-09-24' AS Date), N'c87f8def-e8df-49c7-ad61-fc24b9f9a642', N'c2991ce1-4e6a-4f10-8386-b60883c9d25a', N'41d29c58-5739-4b5a-8bfb-4fd2ad051c27', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/5b/0b/87/5b0b8701-b7f3-a8e6-4940-de86a5bf9245/mzaf_7743924693910666459.plus.aac.p.m4a'),
(N'c1b2c3d4-1111-4222-8333-000000000007', N'Territorial Pissings',    143, N'Faixa 07 do álbum Nevermind — Nirvana.', N'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/95/fd/b9/95fdb9b2-6d2b-92a6-97f2-51c1a6d77f1a/00602527874609.rgb.jpg/600x600bb.jpg', CAST(N'1991-09-24' AS Date), N'c87f8def-e8df-49c7-ad61-fc24b9f9a642', N'c2991ce1-4e6a-4f10-8386-b60883c9d25a', N'41d29c58-5739-4b5a-8bfb-4fd2ad051c27', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/bf/23/01/bf2301dd-33fb-6938-dd7c-e1bb96e7bb72/mzaf_4708219920098301783.plus.aac.p.m4a'),
(N'c1b2c3d4-1111-4222-8333-000000000008', N'Drain You',               224, N'Faixa 08 do álbum Nevermind — Nirvana.', N'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/95/fd/b9/95fdb9b2-6d2b-92a6-97f2-51c1a6d77f1a/00602527874609.rgb.jpg/600x600bb.jpg', CAST(N'1991-09-24' AS Date), N'c87f8def-e8df-49c7-ad61-fc24b9f9a642', N'c2991ce1-4e6a-4f10-8386-b60883c9d25a', N'41d29c58-5739-4b5a-8bfb-4fd2ad051c27', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/92/11/0b/92110bb1-3412-8819-cc91-72ef7a24b221/mzaf_7218167161077612123.plus.aac.p.m4a'),
(N'c1b2c3d4-1111-4222-8333-000000000009', N'Lounge Act',              156, N'Faixa 09 do álbum Nevermind — Nirvana.', N'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/95/fd/b9/95fdb9b2-6d2b-92a6-97f2-51c1a6d77f1a/00602527874609.rgb.jpg/600x600bb.jpg', CAST(N'1991-09-24' AS Date), N'c87f8def-e8df-49c7-ad61-fc24b9f9a642', N'c2991ce1-4e6a-4f10-8386-b60883c9d25a', N'41d29c58-5739-4b5a-8bfb-4fd2ad051c27', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/2d/62/33/2d62330f-6c10-dc3a-3ac5-b995e40e111e/mzaf_14207912607352697560.plus.aac.p.m4a'),
(N'c1b2c3d4-1111-4222-8333-000000000010', N'Stay Away',               212, N'Faixa 10 do álbum Nevermind — Nirvana.', N'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/95/fd/b9/95fdb9b2-6d2b-92a6-97f2-51c1a6d77f1a/00602527874609.rgb.jpg/600x600bb.jpg', CAST(N'1991-09-24' AS Date), N'c87f8def-e8df-49c7-ad61-fc24b9f9a642', N'c2991ce1-4e6a-4f10-8386-b60883c9d25a', N'41d29c58-5739-4b5a-8bfb-4fd2ad051c27', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/68/04/9e/68049ef3-f6fb-b444-78cc-ed4a5e4fdd82/mzaf_11423533045884058284.plus.aac.p.m4a'),
(N'c1b2c3d4-1111-4222-8333-000000000011', N'On A Plain',              196, N'Faixa 11 do álbum Nevermind — Nirvana.', N'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/95/fd/b9/95fdb9b2-6d2b-92a6-97f2-51c1a6d77f1a/00602527874609.rgb.jpg/600x600bb.jpg', CAST(N'1991-09-24' AS Date), N'c87f8def-e8df-49c7-ad61-fc24b9f9a642', N'c2991ce1-4e6a-4f10-8386-b60883c9d25a', N'41d29c58-5739-4b5a-8bfb-4fd2ad051c27', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/3d/80/2f/3d802f94-7206-caca-1338-520e0ed9ba90/mzaf_14682969157588617929.plus.aac.p.m4a'),
(N'c1b2c3d4-1111-4222-8333-000000000012', N'Something In The Way',    232, N'Faixa 12 do álbum Nevermind — Nirvana.', N'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/95/fd/b9/95fdb9b2-6d2b-92a6-97f2-51c1a6d77f1a/00602527874609.rgb.jpg/600x600bb.jpg', CAST(N'1991-09-24' AS Date), N'c87f8def-e8df-49c7-ad61-fc24b9f9a642', N'c2991ce1-4e6a-4f10-8386-b60883c9d25a', N'41d29c58-5739-4b5a-8bfb-4fd2ad051c27', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a4/e0/94/a4e09484-97a9-1759-0586-30fdc97e7bc9/mzaf_6296980968696163428.plus.aac.p.m4a'),
(N'c1b2c3d4-1111-4222-8333-000000000013', N'Endless, Nameless',       403, N'Faixa 13 (bônus) do álbum Nevermind — Nirvana.', N'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/95/fd/b9/95fdb9b2-6d2b-92a6-97f2-51c1a6d77f1a/00602527874609.rgb.jpg/600x600bb.jpg', CAST(N'1991-09-24' AS Date), N'c87f8def-e8df-49c7-ad61-fc24b9f9a642', N'c2991ce1-4e6a-4f10-8386-b60883c9d25a', N'41d29c58-5739-4b5a-8bfb-4fd2ad051c27', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/dc/0b/24/dc0b2462-b21b-efaa-0d7e-48d2be4a991c/mzaf_7394089891865948818.plus.aac.p.m4a'),

-- ----------------------------------------------------------------------------
-- ÁLBUM 2: Rompendo a Barreira do Tempo - Rodolfo Abrantes (13 faixas)
-- ----------------------------------------------------------------------------
(N'c1b2c3d4-2222-4333-8444-000000000001', N'Nível Raso',                        253, N'Faixa 01 do álbum Rompendo a Barreira do Tempo — Rodolfo Abrantes.', N'https://cdn-images.dzcdn.net/images/cover/2cffc5c9c2f5a37345d0dc1766bdc93a/0x1900-000000-80-0-0.jpg', CAST(N'2012-11-01' AS Date), N'b1b2c3d4-1111-4222-8333-111111111111', N'a1b2c3d4-1111-4222-8333-111111111111', N'24bae641-2cfa-47d9-b22a-8b3bbe042f69', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/9f/87/13/9f871322-59f5-8155-4c9b-626ff2c6f5bb/mzaf_707202724613903747.plus.aac.p.m4a'),
(N'c1b2c3d4-2222-4333-8444-000000000002', N'Uma Luz Que Não Pode Se Apagar',    293, N'Faixa 02 do álbum Rompendo a Barreira do Tempo — Rodolfo Abrantes.', N'https://cdn-images.dzcdn.net/images/cover/2cffc5c9c2f5a37345d0dc1766bdc93a/0x1900-000000-80-0-0.jpg', CAST(N'2012-11-01' AS Date), N'b1b2c3d4-1111-4222-8333-111111111111', N'a1b2c3d4-1111-4222-8333-111111111111', N'24bae641-2cfa-47d9-b22a-8b3bbe042f69', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/94/6b/16/946b16c2-188f-783a-6b84-4af8ef0b6609/mzaf_15743316285381360650.plus.aac.p.m4a'),
(N'c1b2c3d4-2222-4333-8444-000000000003', N'Paz Aos Homens',                    334, N'Faixa 03 do álbum Rompendo a Barreira do Tempo — Rodolfo Abrantes.', N'https://cdn-images.dzcdn.net/images/cover/2cffc5c9c2f5a37345d0dc1766bdc93a/0x1900-000000-80-0-0.jpg', CAST(N'2012-11-01' AS Date), N'b1b2c3d4-1111-4222-8333-111111111111', N'a1b2c3d4-1111-4222-8333-111111111111', N'24bae641-2cfa-47d9-b22a-8b3bbe042f69', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/81/7a/55/817a55c8-7c58-8425-75b1-838268c07ab4/mzaf_16745431522043124886.plus.aac.p.m4a'),
(N'c1b2c3d4-2222-4333-8444-000000000004', N'Nem Lua, Nem Sol',                  258, N'Faixa 04 do álbum Rompendo a Barreira do Tempo — Rodolfo Abrantes.', N'https://cdn-images.dzcdn.net/images/cover/2cffc5c9c2f5a37345d0dc1766bdc93a/0x1900-000000-80-0-0.jpg', CAST(N'2012-11-01' AS Date), N'b1b2c3d4-1111-4222-8333-111111111111', N'a1b2c3d4-1111-4222-8333-111111111111', N'24bae641-2cfa-47d9-b22a-8b3bbe042f69', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8b/d9/7a/8bd97aa7-4682-bb58-41d9-9f22669d29cb/mzaf_7588978357061879842.plus.aac.p.m4a'),
(N'c1b2c3d4-2222-4333-8444-000000000005', N'Quando o Céu Parou Pra Me Abraçar', 253, N'Faixa 05 do álbum Rompendo a Barreira do Tempo — Rodolfo Abrantes.', N'https://cdn-images.dzcdn.net/images/cover/2cffc5c9c2f5a37345d0dc1766bdc93a/0x1900-000000-80-0-0.jpg', CAST(N'2012-11-01' AS Date), N'b1b2c3d4-1111-4222-8333-111111111111', N'a1b2c3d4-1111-4222-8333-111111111111', N'24bae641-2cfa-47d9-b22a-8b3bbe042f69', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/93/dd/fd/93ddfd40-ab74-1daf-75e9-dcc41e083253/mzaf_11372986961980336627.plus.aac.p.m4a'),
(N'c1b2c3d4-2222-4333-8444-000000000006', N'Até Que A Casa Esteja Cheia',       346, N'Faixa 06 do álbum Rompendo a Barreira do Tempo — Rodolfo Abrantes.', N'https://cdn-images.dzcdn.net/images/cover/2cffc5c9c2f5a37345d0dc1766bdc93a/0x1900-000000-80-0-0.jpg', CAST(N'2012-11-01' AS Date), N'b1b2c3d4-1111-4222-8333-111111111111', N'a1b2c3d4-1111-4222-8333-111111111111', N'24bae641-2cfa-47d9-b22a-8b3bbe042f69', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/87/3c/96/873c969c-b3b6-13f5-bca3-a0a0d6a97469/mzaf_16710193857223627978.plus.aac.p.m4a'),
(N'c1b2c3d4-2222-4333-8444-000000000007', N'No Teu Jardim',                     349, N'Faixa 07 do álbum Rompendo a Barreira do Tempo — Rodolfo Abrantes.', N'https://cdn-images.dzcdn.net/images/cover/2cffc5c9c2f5a37345d0dc1766bdc93a/0x1900-000000-80-0-0.jpg', CAST(N'2012-11-01' AS Date), N'b1b2c3d4-1111-4222-8333-111111111111', N'a1b2c3d4-1111-4222-8333-111111111111', N'24bae641-2cfa-47d9-b22a-8b3bbe042f69', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a5/e7/ce/a5e7ce82-fa1f-7159-d6a8-6b9de7fdf988/mzaf_12955967865507038822.plus.aac.p.m4a'),
(N'c1b2c3d4-2222-4333-8444-000000000008', N'Há Um Lugar Pra Mim',               305, N'Faixa 08 do álbum Rompendo a Barreira do Tempo — Rodolfo Abrantes.', N'https://cdn-images.dzcdn.net/images/cover/2cffc5c9c2f5a37345d0dc1766bdc93a/0x1900-000000-80-0-0.jpg', CAST(N'2012-11-01' AS Date), N'b1b2c3d4-1111-4222-8333-111111111111', N'a1b2c3d4-1111-4222-8333-111111111111', N'24bae641-2cfa-47d9-b22a-8b3bbe042f69', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/09/6b/5f/096b5fae-34d3-860c-40b4-f8a509963569/mzaf_12740710583370276584.plus.aac.p.m4a'),
(N'c1b2c3d4-2222-4333-8444-000000000009', N'Vem Derramar',                      294, N'Faixa 09 do álbum Rompendo a Barreira do Tempo — Rodolfo Abrantes.', N'https://cdn-images.dzcdn.net/images/cover/2cffc5c9c2f5a37345d0dc1766bdc93a/0x1900-000000-80-0-0.jpg', CAST(N'2012-11-01' AS Date), N'b1b2c3d4-1111-4222-8333-111111111111', N'a1b2c3d4-1111-4222-8333-111111111111', N'24bae641-2cfa-47d9-b22a-8b3bbe042f69', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1f/66/e6/1f66e6b1-c693-20ff-f845-e0ee44057ee9/mzaf_6587053027218157461.plus.aac.p.m4a'),
(N'c1b2c3d4-2222-4333-8444-000000000010', N'Mate A Besta',                      394, N'Faixa 10 do álbum Rompendo a Barreira do Tempo — Rodolfo Abrantes.', N'https://cdn-images.dzcdn.net/images/cover/2cffc5c9c2f5a37345d0dc1766bdc93a/0x1900-000000-80-0-0.jpg', CAST(N'2012-11-01' AS Date), N'b1b2c3d4-1111-4222-8333-111111111111', N'a1b2c3d4-1111-4222-8333-111111111111', N'24bae641-2cfa-47d9-b22a-8b3bbe042f69', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e9/5c/64/e95c64f8-6d38-4a91-ebe3-dc9e5099d446/mzaf_2027642526697322318.plus.aac.p.m4a'),
(N'c1b2c3d4-2222-4333-8444-000000000011', N'Castiçais De Ouro',                 294, N'Faixa 11 do álbum Rompendo a Barreira do Tempo — Rodolfo Abrantes.', N'https://cdn-images.dzcdn.net/images/cover/2cffc5c9c2f5a37345d0dc1766bdc93a/0x1900-000000-80-0-0.jpg', CAST(N'2012-11-01' AS Date), N'b1b2c3d4-1111-4222-8333-111111111111', N'a1b2c3d4-1111-4222-8333-111111111111', N'24bae641-2cfa-47d9-b22a-8b3bbe042f69', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/73/54/9b/73549b60-7a29-9e38-66c7-aa26c1f1bdd2/mzaf_11029006784133976968.plus.aac.p.m4a'),
(N'c1b2c3d4-2222-4333-8444-000000000012', N'Parecido Contigo',                  304, N'Faixa 12 do álbum Rompendo a Barreira do Tempo — Rodolfo Abrantes.', N'https://cdn-images.dzcdn.net/images/cover/2cffc5c9c2f5a37345d0dc1766bdc93a/0x1900-000000-80-0-0.jpg', CAST(N'2012-11-01' AS Date), N'b1b2c3d4-1111-4222-8333-111111111111', N'a1b2c3d4-1111-4222-8333-111111111111', N'24bae641-2cfa-47d9-b22a-8b3bbe042f69', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/3d/69/86/3d6986f2-c34b-f4da-f751-73bc8c13bb0c/mzaf_17147417458184662098.plus.aac.p.m4a'),
(N'c1b2c3d4-2222-4333-8444-000000000013', N'Bônus',                             172, N'Faixa 13 do álbum Rompendo a Barreira do Tempo — Rodolfo Abrantes.', N'https://cdn-images.dzcdn.net/images/cover/2cffc5c9c2f5a37345d0dc1766bdc93a/0x1900-000000-80-0-0.jpg', CAST(N'2012-11-01' AS Date), N'b1b2c3d4-1111-4222-8333-111111111111', N'a1b2c3d4-1111-4222-8333-111111111111', N'24bae641-2cfa-47d9-b22a-8b3bbe042f69', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/01/83/be/0183be51-98b2-e502-ca88-a7b72c346382/mzaf_6402068400196061877.plus.aac.p.m4a'),

-- ----------------------------------------------------------------------------
-- ÁLBUM 3: MA - Mateus Asato (15 faixas — previewUrls atualizadas via JSON)
-- ----------------------------------------------------------------------------
(N'c1b2c3d4-3333-4444-8555-000000000001', N'MA',                                   84,  N'Faixa 01 do álbum MA — Mateus Asato.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10', CAST(N'2020-08-14' AS Date), N'b1b2c3d4-2222-4333-8444-222222222222', N'a1b2c3d4-2222-4333-8444-222222222222', N'8a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a4/bc/45/a4bc4526-23fb-2224-6c67-8730bb01423f/mzaf_1153775561996720395.plus.aac.p.m4a'),
(N'c1b2c3d4-3333-4444-8555-000000000002', N'Otsukare!',                            157, N'Faixa 02 do álbum MA — Mateus Asato.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10', CAST(N'2020-08-14' AS Date), N'b1b2c3d4-2222-4333-8444-222222222222', N'a1b2c3d4-2222-4333-8444-222222222222', N'8a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/39/e1/d9/39e1d934-8f5a-c0b1-b0b4-8d3fbb11d8b4/mzaf_8989016764200303092.plus.aac.p.m4a'),
(N'c1b2c3d4-3333-4444-8555-000000000003', N'Rush',                                 164, N'Faixa 03 do álbum MA — Mateus Asato.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10', CAST(N'2020-08-14' AS Date), N'b1b2c3d4-2222-4333-8444-222222222222', N'a1b2c3d4-2222-4333-8444-222222222222', N'8a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/3b/ff/d0/3bffd024-911f-a294-7c21-4ab0762991c3/mzaf_16286615449339463700.plus.aac.p.m4a'),
(N'c1b2c3d4-3333-4444-8555-000000000004', N'Wasted Hit',                           125, N'Faixa 04 do álbum MA — Mateus Asato.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10', CAST(N'2020-08-14' AS Date), N'b1b2c3d4-2222-4333-8444-222222222222', N'a1b2c3d4-2222-4333-8444-222222222222', N'8a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/fc/60/b1/fc60b186-ec71-2d4c-72c1-e74fd56a2af5/mzaf_971085070997368871.plus.aac.p.m4a'),
(N'c1b2c3d4-3333-4444-8555-000000000005', N'Mellow',                               231, N'Faixa 05 do álbum MA — Mateus Asato.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10', CAST(N'2020-08-14' AS Date), N'b1b2c3d4-2222-4333-8444-222222222222', N'a1b2c3d4-2222-4333-8444-222222222222', N'8a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b2/46/51/b2465199-d1d1-0d9b-285e-93590f3c5878/mzaf_1204494335542339674.plus.aac.p.m4a'),
(N'c1b2c3d4-3333-4444-8555-000000000006', N'Cryin''',                              194, N'Faixa 06 do álbum MA — Mateus Asato.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10', CAST(N'2020-08-14' AS Date), N'b1b2c3d4-2222-4333-8444-222222222222', N'a1b2c3d4-2222-4333-8444-222222222222', N'8a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a7/0e/ea/a70eea9e-b633-9198-cbbc-db7d3b412c69/mzaf_17799486915287244176.plus.aac.p.m4a'),
(N'c1b2c3d4-3333-4444-8555-000000000007', N'The Breakup Song',                     161, N'Faixa 07 do álbum MA — Mateus Asato.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10', CAST(N'2020-08-14' AS Date), N'b1b2c3d4-2222-4333-8444-222222222222', N'a1b2c3d4-2222-4333-8444-222222222222', N'8a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e7/3a/4b/e73a4b0e-6d93-3b1b-c89b-902f953d9102/mzaf_5338064197534703280.plus.aac.p.m4a'),
(N'c1b2c3d4-3333-4444-8555-000000000008', N'Time',                                 209, N'Faixa 08 do álbum MA — Mateus Asato.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10', CAST(N'2020-08-14' AS Date), N'b1b2c3d4-2222-4333-8444-222222222222', N'a1b2c3d4-2222-4333-8444-222222222222', N'8a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/46/63/c3/4663c30a-e178-47b3-98c5-1c7d92e4d5c9/mzaf_5943095538352165911.plus.aac.p.m4a'),
(N'c1b2c3d4-3333-4444-8555-000000000009', N'North',                                262, N'Faixa 09 do álbum MA — Mateus Asato.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10', CAST(N'2020-08-14' AS Date), N'b1b2c3d4-2222-4333-8444-222222222222', N'a1b2c3d4-2222-4333-8444-222222222222', N'8a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f2/cd/a2/f2cda2cd-ee88-a7f0-3ca8-25a27350e2ba/mzaf_799162660283270571.plus.aac.p.m4a'),
(N'c1b2c3d4-3333-4444-8555-000000000010', N'Change',                               171, N'Faixa 10 do álbum MA — Mateus Asato.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10', CAST(N'2020-08-14' AS Date), N'b1b2c3d4-2222-4333-8444-222222222222', N'a1b2c3d4-2222-4333-8444-222222222222', N'8a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e1/46/e2/e146e239-30f2-6dd5-acd3-eed35710a5a1/mzaf_4535355231052076013.plus.aac.p.m4a'),
(N'c1b2c3d4-3333-4444-8555-000000000011', N'Kyoto''s Jam',                         268, N'Faixa 11 do álbum MA — Mateus Asato.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10', CAST(N'2020-08-14' AS Date), N'b1b2c3d4-2222-4333-8444-222222222222', N'a1b2c3d4-2222-4333-8444-222222222222', N'8a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/94/93/53/94935358-0cd8-0186-3a67-8abf12f92a51/mzaf_18367456881608246210.plus.aac.p.m4a'),
(N'c1b2c3d4-3333-4444-8555-000000000012', N'Kawaii',                               181, N'Faixa 12 do álbum MA — Mateus Asato.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10', CAST(N'2020-08-14' AS Date), N'b1b2c3d4-2222-4333-8444-222222222222', N'a1b2c3d4-2222-4333-8444-222222222222', N'8a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ac/66/e2/ac66e2ab-7c2d-e6c6-2663-f041dd572d7c/mzaf_6962832471295708867.plus.aac.p.m4a'),
(N'c1b2c3d4-3333-4444-8555-000000000013', N'Goodbye.',                             195, N'Faixa 13 do álbum MA — Mateus Asato.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10', CAST(N'2020-08-14' AS Date), N'b1b2c3d4-2222-4333-8444-222222222222', N'a1b2c3d4-2222-4333-8444-222222222222', N'8a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/dd/49/5c/dd495cd3-2cfa-10cd-f4f5-67b9323bdd13/mzaf_7599800104093823795.plus.aac.p.m4a'),
(N'c1b2c3d4-3333-4444-8555-000000000014', N'HENDRIX',                              205, N'Faixa 14 do álbum MA — Mateus Asato.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10', CAST(N'2020-08-14' AS Date), N'b1b2c3d4-2222-4333-8444-222222222222', N'a1b2c3d4-2222-4333-8444-222222222222', N'8a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/45/95/cc/4595cce6-5f8c-5575-e258-bec9b2227a0a/mzaf_7322928046456243194.plus.aac.p.m4a'),
(N'c1b2c3d4-3333-4444-8555-000000000015', N'too nerdy for pop, too pop for nerds', 186, N'Faixa 15 do álbum MA — Mateus Asato.', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRisHUPYw88nQryLxcFxzlK56X2h7fzhxO7h7eY-8up4nLALm1rB_5xswY&s=10', CAST(N'2020-08-14' AS Date), N'b1b2c3d4-2222-4333-8444-222222222222', N'a1b2c3d4-2222-4333-8444-222222222222', N'8a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d', N'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/92/2d/d1/922dd1e4-d13e-7563-4459-0e1823543e29/mzaf_13340054810388664365.plus.aac.p.m4a');
GO

-- ============================================================================
-- 5. USUARIO
-- ============================================================================
INSERT INTO [dbo].[Usuario] ([idUsuario], [nome], [email], [senha], [tipoUsuario], [ativo]) VALUES
(N'011322d9-1919-4695-8393-0fad39e9b1dd', N'Luccas', N'luccas@email.com', N'$2a$12$WU7CHsL.WP0BXGcGxbSatOhug8QGjjXHo4xrejqB7cEDPKwHqNksK', N'usuario', 1),
(N'e51e53c5-b128-48ff-bb86-5d9701b033d0', N'luccas', N'luccas@gmail.com', N'senai@134', N'admin', 0),
(N'306eff27-9a37-4d88-83e6-86a78f6bc9a8', N'luccas', N'luccas@mail.com',  N'$2a$12$WU7CHsL.WP0BXGcGxbSatOhug8QGjjXHo4xrejqB7cEDPKwHqNksK', N'admin', 1),
(N'fec7c932-c4c3-4d34-b750-d344a5a405c3', N'Laura',  N'laura@email.com',  N'DE34E933164963374C10B554833E4AB1BC844F337B63ED9028EDAAD92DD79F87', N'admin', 1);
GO

-- ============================================================================
-- 6. AVALIACAO
-- ============================================================================
INSERT INTO [dbo].[Avaliacao] ([idAvaliacao], [idUsuario], [idMusica], [nota], [comentario]) VALUES
(N'efa4cc76-b9b1-449a-9d65-531b4654cfaf', N'011322d9-1919-4695-8393-0fad39e9b1dd', N'13e27f8e-06b3-40d6-8980-a634b3f911ab', 5.0, N'muito boa. Guloso aprova ;)'),
(N'a68ec231-5b18-4c2a-b03e-d1641442c2de', N'306eff27-9a37-4d88-83e6-86a78f6bc9a8', N'c1b2c3d4-1111-4222-8333-000000000003', 4.5, N'Riff clássico demais, som perfeito!'),
(N'41b5d9b7-a8e9-4ebb-80ad-e38900e3dc71', N'fec7c932-c4c3-4d34-b750-d344a5a405c3', N'c1b2c3d4-2222-4333-8444-000000000006', 5.0, N'Até Que A Casa Esteja Cheia é emocionante demais!'),
(N'560a3551-a624-4a20-924a-1fcd7a50f2e6', N'011322d9-1919-4695-8393-0fad39e9b1dd', N'c1b2c3d4-3333-4444-8555-000000000007', 4.9, N'The Breakup Song tem um timbre absurdo.'),
(N'd1b2c3d4-1111-4222-8333-000000000005', N'fec7c932-c4c3-4d34-b750-d344a5a405c3', N'c1b2c3d4-2222-4333-8444-000000000001', 4.8, N'Nível Raso abre o álbum com muita força.'),
(N'd1b2c3d4-1111-4222-8333-000000000006', N'306eff27-9a37-4d88-83e6-86a78f6bc9a8', N'c1b2c3d4-3333-4444-8555-000000000011', 5.0, N'Kyoto''s Jam é uma aula de guitarra.');
GO

USE [master]
GO
ALTER DATABASE [MusicasDB] SET READ_WRITE
GO
