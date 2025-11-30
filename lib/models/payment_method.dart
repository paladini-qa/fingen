enum PaymentMethod {
  dinheiro('Dinheiro', '💵'),
  cartaoCredito('Cartão de Crédito', '💳'),
  cartaoDebito('Cartão de Débito', '💳'),
  pix('PIX', '📱'),
  transferencia('Transferência', '🏦'),
  outros('Outros', '💰');

  final String name;
  final String emoji;

  const PaymentMethod(this.name, this.emoji);
}


