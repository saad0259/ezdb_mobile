import 'package:ezdb_mobile/models/member.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses a paginated member response using synthetic data', () {
    final result = PaginatedMemberModel.fromMap({
      'count': 5,
      'data': [
        {'id': 1, 'name': 'Example record', 'postcode': '00000'},
      ],
    });

    expect(result.count, 5);
    expect(result.members, hasLength(1));
    expect(result.members.first.id, 1);
    expect(result.members.first.name, 'Example record');
    expect(result.members.first.postcode, '00000');
    expect(result.members.first.tel1, isEmpty);
  });

  test('uses defaults for missing optional record fields', () {
    final member = MemberModel.fromMap({});

    expect(member.id, 0);
    expect(member.name, 'N/A');
    expect(member.address, 'N/A');
    expect(member.ic, isEmpty);
  });
}
