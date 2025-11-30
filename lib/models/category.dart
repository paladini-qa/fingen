enum Category {
  alimentacao('Alimentação', '🍔'),
  transporte('Transporte', '🚗'),
  moradia('Moradia', '🏠'),
  saude('Saúde', '🏥'),
  educacao('Educação', '📚'),
  lazer('Lazer', '🎮'),
  compras('Compras', '🛒'),
  outros('Outros', '📦');

  final String name;
  final String emoji;

  const Category(this.name, this.emoji);
}


