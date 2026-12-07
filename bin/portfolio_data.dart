import 'dart:convert';

import 'package:portfolio_api/portfolio_api.dart';

void main() {
  final store = PortfolioStore();
  print(const JsonEncoder.withIndent('  ').convert(portfolioToJson(store)));
}
