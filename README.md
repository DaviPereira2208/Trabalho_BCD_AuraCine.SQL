## Descrição do que foi feito na Atividade

Nesta atividade, foram feitos uma procedure e uma trigger para o banco de dados AuraCine.

A procedure `RegistrarCompra` permite cadastrar uma nova compra para um cliente, registrando a data, o valor inicial e o status da compra. Sua execução é feita por meio do comando `CALL`.

A trigger `AtualizarValorCompra` é executada automaticamente após a inserção de um ingresso na tabela `ingressos`. Ela atualiza o campo `valor_total` da compra correspondente, somando os preços dos ingressos vinculados a ela.

Os testes foram realizados no MySQL Workbench, verificando a execução da procedure e o funcionamento automático da trigger.

## 📸 Demonstração do Projeto

### Clientes
<img width="748" height="433" alt="image" src="https://github.com/user-attachments/assets/52dba993-6dc3-4264-96bc-16e88817a9f7" />

### Compras
<img width="645" height="440" alt="image" src="https://github.com/user-attachments/assets/2d44400f-a72b-451d-927b-3b4b5c25ec70" />

### Ingressos
<img width="600" height="428" alt="image" src="https://github.com/user-attachments/assets/cabf010b-137e-44ac-813a-12a282c95120" />

### Valor-Compra
<img width="520" height="455" alt="image" src="https://github.com/user-attachments/assets/fbe9b0f8-5853-478b-b470-135de29585cc" />
