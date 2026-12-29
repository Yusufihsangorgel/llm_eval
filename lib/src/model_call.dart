/// Signature of a function that sends [prompt] to a language model and
/// returns the raw text of its response.
///
/// The harness does not ship a model client. Bind this to whatever you
/// already use: a call through your model client, a local HTTP request,
/// or an offline fake that returns canned answers in tests.
///
/// The harness sends a single user prompt per call. If your model needs
/// a system prompt or conversation history, encode it in your binding.
typedef ModelCall = Future<String> Function(String prompt);
