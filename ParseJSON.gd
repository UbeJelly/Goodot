extends Node
## Parses JSON from HTTPRequest's body after request completion.


func parse_JSON(body: PackedByteArray) -> Variant:
	var json := JSON.new()
	var string: String = body.get_string_from_utf8()
	var error: int = json.parse(string)

	if error == OK:
		var data: Variant = json.data
		if typeof(data) == TYPE_ARRAY or typeof(data) == TYPE_DICTIONARY:
			print(JSON.stringify(data, "\t")+"\n")
			return data
		elif typeof(data) == TYPE_STRING:
			print("Received blob content.")
			return data
		else:
			print("❌ parse_JSON() failed. Unexpected data.")
			return {}
	else:
		print("❌ parse_JSON() error: ", json.get_error_message(), " in ", string, " at line ", json.get_error_line(), ".")
		return {}
