Nesta atividade, foram feitos uma procedure e uma trigger para o banco de dados AuraCine.

A procedure `RegistrarCompra` permite cadastrar uma nova compra para um cliente, registrando a data, o valor inicial e o status da compra. Sua execução é feita por meio do comando `CALL`.

A trigger `AtualizarValorCompra` é executada automaticamente após a inserção de um ingresso na tabela `ingressos`. Ela atualiza o campo `valor_total` da compra correspondente, somando os preços dos ingressos vinculados a ela.

Os testes foram realizados no MySQL Workbench, verificando a execução da procedure e o funcionamento automático da trigger.
