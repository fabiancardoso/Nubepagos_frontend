

import 'package:nubepagos/core/responses/card_response.dart';
import 'package:nubepagos/features/card/data/data_sources/card_data_source.dart';
import 'package:nubepagos/features/card/domain/repositories/card_respository.dart';

class CardRepositoryImpl implements CardRespository{
  CardDataSource dataSource;
  CardRepositoryImpl(this.dataSource);

  @override
  Future<CardResponse> fetchByAccountID(String token)async {
    return await dataSource.fetchByAccountID(token);
  }
}