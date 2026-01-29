extends Node

func _ready() -> void:
	print("=== TESTS DE TRAGO ===")
	test_agregar_ingredientes()
	test_comparacion_exacta()
	test_comparacion_con_repeticiones()
	test_comparacion_orden_diferente()
	test_coincidencia_parcial()
	print("=== TODOS LOS TESTS PASARON ===")

func test_agregar_ingredientes() -> void:
	var trago = Trago.new()
	assert(trago.is_vacio(), "Trago debería estar vacío")
	
	assert(trago.add_ingrediente(1, "Vodka"), "Debería agregar Vodka")
	assert(trago.get_cantidad() == 1, "Debería tener 1 ingrediente")
	
	assert(trago.add_ingrediente(1, "Vodka"), "Debería agregar segundo Vodka")
	assert(trago.get_cantidad() == 2, "Debería tener 2 ingredientes")
	
	assert(trago.add_ingrediente(3, "Hielo"), "Debería agregar Hielo")
	assert(trago.is_completo(), "Trago debería estar completo")
	
	assert(not trago.add_ingrediente(5, "Limón"), "No debería agregar 4to ingrediente")
	
	print("✓ test_agregar_ingredientes")

func test_comparacion_exacta() -> void:
	var trago1 = Trago.new()
	trago1.add_ingrediente(1, "Vodka")
	trago1.add_ingrediente(2, "Coca")
	trago1.add_ingrediente(3, "Hielo")
	
	var trago2 = Trago.new()
	trago2.add_ingrediente(1, "Vodka")
	trago2.add_ingrediente(2, "Coca")
	trago2.add_ingrediente(3, "Hielo")
	
	assert(trago1.coincide_con(trago2), "Tragos idénticos deberían coincidir")
	
	print("✓ test_comparacion_exacta")

func test_comparacion_con_repeticiones() -> void:
	var trago1 = Trago.new()
	trago1.add_ingrediente(1, "Vodka")
	trago1.add_ingrediente(1, "Vodka")
	trago1.add_ingrediente(3, "Hielo")
	
	var trago2 = Trago.new()
	trago2.add_ingrediente(1, "Vodka")
	trago2.add_ingrediente(3, "Hielo")
	trago2.add_ingrediente(3, "Hielo")
	
	assert(not trago1.coincide_con(trago2), "Tragos con diferentes repeticiones NO deberían coincidir")
	
	print("✓ test_comparacion_con_repeticiones")

func test_comparacion_orden_diferente() -> void:
	var trago1 = Trago.new()
	trago1.add_ingrediente(1, "Vodka")
	trago1.add_ingrediente(1, "Vodka")
	trago1.add_ingrediente(3, "Hielo")
	
	var trago2 = Trago.new()
	trago2.add_ingrediente(3, "Hielo")
	trago2.add_ingrediente(1, "Vodka")
	trago2.add_ingrediente(1, "Vodka")
	
	assert(trago1.coincide_con(trago2), "Orden no debería importar")
	
	print("✓ test_comparacion_orden_diferente")

func test_coincidencia_parcial() -> void:
	var trago1 = Trago.new()
	trago1.add_ingrediente(1, "Vodka")
	trago1.add_ingrediente(1, "Vodka")
	trago1.add_ingrediente(3, "Hielo")
	
	var trago2 = Trago.new()
	trago2.add_ingrediente(1, "Vodka")
	trago2.add_ingrediente(2, "Coca")
	trago2.add_ingrediente(3, "Hielo")
	
	var coincidencias = trago1.get_ingredientes_coincidentes(trago2)
	assert(coincidencias == 2, "Deberían coincidir 2 ingredientes (1 Vodka + 1 Hielo)")
	
	print("✓ test_coincidencia_parcial")
