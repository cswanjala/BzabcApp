enum UserRole {
  superIntendent,
  parents,
  students,
  teacher,
  principal,
  administrator,
  superAdministrator,
  affiliate,
  undefined
}

Map<String, UserRole> userRoleNames = {
  "Undefined": UserRole.undefined,
  "Superintendent": UserRole.superIntendent,
  "Parents": UserRole.parents,
  "Student": UserRole.students,
  "Teacher": UserRole.teacher,
  "Principal": UserRole.principal,
  "Administrator": UserRole.administrator,
  "Superadministrator": UserRole.superAdministrator,
  "Affiliate": UserRole.affiliate
};

Map<int, UserRole> userRoleIds = {
  0: UserRole.undefined,
  1: UserRole.superIntendent,
  2: UserRole.parents,
  3: UserRole.students,
  4: UserRole.teacher,
  5: UserRole.principal,
  6: UserRole.administrator,
  7: UserRole.superAdministrator,
  8: UserRole.affiliate,
};

String mapDataToKey<T>(T data, Map<String, T> map) =>
    map.keys.toList().firstWhere((key) => map[key] == data);
