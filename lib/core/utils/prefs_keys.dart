enum PrefsKey {
  accessToken('access_token'),
  email('email'),
  fullName('full_name'),
  languageCode('language_code');

  const PrefsKey(this.value);

  final String value;
}
