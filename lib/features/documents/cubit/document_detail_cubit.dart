import 'package:flutter_bloc/flutter_bloc.dart';
import 'document_detail_state.dart';

enum DocumentType { citizenId, passport, familyCard, vehicle }

class DocumentDetailCubit extends Cubit<DocumentDetailState> {
  DocumentDetailCubit() : super(DocumentDetailInitial());

  void loadDocument(DocumentType type) async {
    emit(DocumentDetailLoading());
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 600));

    // Mock data based on document type
    Map<String, dynamic> data = {};
    switch (type) {
      case DocumentType.citizenId:
        data = {
          'idNumber': '1047892341',
          'nameEN': 'HAMZA AHMED AL-DOSARI',
          'nameAR': 'حمزة أحمد الدوسري',
          'dob': '12/05/1990',
          'expiry': '20/10/2030',
          'version': '1',
        };
        break;
      case DocumentType.passport:
        data = {
          'passportNumber': 'X8923410',
          'name': 'HAMZA AHMED',
          'nationality': 'SAUDI ARABIA',
          'issueDate': '10/01/2021',
          'expiryDate': '10/01/2031',
        };
        break;
      case DocumentType.familyCard:
        data = {
          'familyId': '2019847321',
          'headName': 'HAMZA AHMED AL-DOSARI',
          'members': [
            {'name': 'Fatima', 'relation': 'Wife', 'id': '105...'},
            {'name': 'Omar', 'relation': 'Son', 'id': '108...'},
            {'name': 'Sarah', 'relation': 'Daughter', 'id': '109...'},
          ]
        };
        break;
      case DocumentType.vehicle:
        data = {
          'plateNumber': 'B R A 1421',
          'make': 'Toyota Camry',
          'year': '2022',
          'insuranceExpiry': '04/11/2026',
          'registrationExpiry': '12/08/2025',
        };
        break;
    }

    emit(DocumentDetailLoaded(data));
  }
}
