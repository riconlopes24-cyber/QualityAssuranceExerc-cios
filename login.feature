
#language: pt

Funcionalidade: Tela de Login
como aluno do Portal EBAC
quero me autenticar
Para visualizar minhas notas

Contexto:
Dado que eu acesse a página de Autenticação do portal EBAC

Cenário: Autenticação Válida
Quando eu digitar o usuário joao@ebac.com.br
E a senha senha@123
Então deve exibir uma mensagem de boas vindas: Ola Joao

Cenário: Usuário Inexistente
Quando eu digitar o usuário joao_teste@ebac.com.br
E a senha senha@123
Então deve exibir uma mensagem de alerta: Usuário inexistente

Cenário: Senha inválida
Quando eu digitar o usuário joao@ebac.com.br
E a senha senha@321
Então deve exibir uma mensagem de alerta: Senha Inválida

Cenário: Autenticar Multiplos Usuarios
Quando eu digitar o <usuario>      
E a <senha>
Então deve exibir uma mensagem de alerta: Senha Inválida

Exemplos:
|usuario|senha|mensagem|
|"joao@ebac.com.br"|"teste@123"|"Ola Joao!"
|"joao@ebac.com.br"|"teste@123"|"Ola Joao!"
|"joao@ebac.com.br"|"teste@123"|"Ola Joao!"