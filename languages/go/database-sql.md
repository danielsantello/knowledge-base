# Go - database/sql e conexão MySQL

[Base de Conhecimento](../../README.md) › [Go](go.md)

<a id="sumário"></a>

## Sumário

- [O que é *sql.DB](#pool)
- [Configurar o driver MySQL](#driver)
- [Dimensionar e monitorar o pool](#ajustes)
- [Prática e referências](#labs)

<a id="pool"></a>

## O que é *sql.DB

database/sql fornece uma interface comum de acesso a bancos relacionais por meio de drivers. *sql.DB é um gerenciador de conexões, normalmente compartilhado por toda a aplicação e seguro para uso concorrente, não uma conexão individual. sql.Open verifica o driver/DSN conforme a implementação e pode retornar sem abrir uma conexão. PingContext confirma que é possível obter uma conexão e comunicar-se com o banco naquele momento; não prova disponibilidade futura nem existência de todas as tabelas.

~~~text
Configuração → sql.Open → *sql.DB (pool)
                           ↓
                  PingContext / QueryContext / ExecContext
                           ↓
                     driver → MySQL
~~~

Ao encerrar a aplicação, feche o pool com Close. Não abra e feche um novo pool para cada requisição. Feche rows, statements e transações conforme necessários.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="driver"></a>

## Configurar o driver MySQL

Em um módulo Go existente, escolha uma versão suportada do driver go-sql-driver/mysql e versione o go.mod/go.sum resultantes. Exemplo de instalação da dependência:

~~~sh
go get github.com/go-sql-driver/mysql
~~~

O exemplo a seguir mostra uma função de infraestrutura reutilizável; o chamador fornece valores de configuração validados e o contexto. Não inclua senhas diretamente no código.

~~~go
package database

import (
    "context"
    "database/sql"
    "fmt"
    "net"
    "strconv"
    "time"

    "github.com/go-sql-driver/mysql"
)

type MySQLConfig struct {
    Host           string
    Port           uint16
    User           string
    Password       string
    Database       string
    ConnectTimeout time.Duration
    TLSConfig      string
}

func OpenMySQL(ctx context.Context, cfg MySQLConfig) (*sql.DB, error) {
    driverConfig := mysql.NewConfig()
    driverConfig.Net = "tcp"
    driverConfig.Addr = net.JoinHostPort(cfg.Host, strconv.FormatUint(uint64(cfg.Port), 10))
    driverConfig.User = cfg.User
    driverConfig.Passwd = cfg.Password
    driverConfig.DBName = cfg.Database
    driverConfig.ParseTime = true
    driverConfig.Loc = time.UTC
    driverConfig.Timeout = cfg.ConnectTimeout
    driverConfig.TLSConfig = cfg.TLSConfig

    db, err := sql.Open("mysql", driverConfig.FormatDSN())
    if err != nil {
        return nil, fmt.Errorf("open MySQL pool: %w", err)
    }

    if err := db.PingContext(ctx); err != nil {
        _ = db.Close()
        return nil, fmt.Errorf("ping MySQL: %w", err)
    }
    return db, nil
}
~~~

Após adicionar o código ao módulo, execute go mod tidy para organizar as dependências. mysql.NewConfig e FormatDSN evitam concatenar credenciais em uma DSN manualmente. net.JoinHostPort trata host/porta, inclusive IPv6. ParseTime ativa conversão de tipos DATE/DATETIME para time.Time nos casos suportados; Loc define localização usada pelo driver, não configura o timezone da sessão MySQL. Context deve ter deadline adequado para a validação. Timeout é timeout de conexão; use contextos próprios ao consultar e avalie readTimeout/writeTimeout se necessário.

TLSConfig é uma configuração do driver. Para conexão remota em produção, configure TLS com verificação de identidade e CA apropriada (true para CA/hostname compatíveis com o trust store; configuração registrada quando necessária). Não aceite skip-verify nem fallback inseguro para contornar erros. Empty TLSConfig só deve ser considerado em laboratório local isolado. Nunca imprima a DSN, senha ou configurações com segredos. O exemplo não fixa tamanho do pool; adapte conforme a carga. A função é um trecho de pacote, não um programa executável independente.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="ajustes"></a>

## Dimensionar e monitorar o pool

sql.DB administra abertura/reutilização de conexões e descarte de conexões inválidas. As opções SetMaxOpenConns, SetMaxIdleConns, SetConnMaxLifetime e SetConnMaxIdleTime definem limites e tempos quando apropriado. Não adote valores fixos de outro projeto: considere conexões disponíveis no MySQL, quantidade de instâncias, concorrência, deadlines e comportamento de proxies. db.Stats() permite acompanhar conexões em uso, ociosas, quantidade de esperas e duração. Limites muito baixos podem causar filas; limites altos podem sobrecarregar o servidor. Use transações com sql.Tx quando necessário.

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>

<a id="labs"></a>

## Prática e referências

- [Go - abertura de um database handle](https://go.dev/doc/database/open-handle)
- [Go - gerenciamento de conexões](https://go.dev/doc/database/manage-connections)
- [go-sql-driver/mysql - documentação do driver](https://github.com/go-sql-driver/mysql)
- [MySQL - administração e diagnóstico](../../docs/mysql-admin.md)

<div align="right"><a href="#sumário">Sumário [↑]</a></div>
<div align="center">· · ·</div>
