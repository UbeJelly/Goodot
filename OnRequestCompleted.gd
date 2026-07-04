extends HTTPRequest


enum Get { TREES, LANGS, BLOBS }
var query: int = Get.TREES


func _ready() -> void:
	get_trees()
	await request_completed
	get_langs()
	await request_completed
	get_blobs()
	await request_completed
	apply_all()


func get_trees() -> void:
	query = Get.TREES
	var error: Error = request("endpoint_trees", ["custom_headers"], HTTPClient.METHOD_GET)
	print_logs(error, "get_trees")


func get_langs() -> void:
	query = Get.LANGS
	var error: Error = request("endpoint_langs", ["custom_headers"], HTTPClient.METHOD_GET)
	print_logs(error, "get_langs")


func get_blobs() -> void:
	query = Get.BLOBS
	var error: Error = request("endpoint_blobs", ["custom_headers"], HTTPClient.METHOD_GET)
	print_logs(error, "get_blobs")


func print_logs(error: Error, method: String) -> void:
	if error == OK: print("%s() requests successful." % method)
	else: print("%s() requests failed. Error code: ", error)


func _on_request_completed() -> void:
	match query:
		Get.TREES: set_trees()
		Get.LANGS: set_langs()
		Get.BLOBS: set_blobs()


func set_trees() -> void: pass
func set_langs() -> void: pass
func set_blobs() -> void: pass

func apply_all() -> void: pass
