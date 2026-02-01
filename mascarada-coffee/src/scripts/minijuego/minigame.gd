extends Node2D

@onready var ingredients: Node2D = $Ingredients
@onready var drink_station: Node = $Drink_station
var actual_coctail: Trago

const UI_BOTON_NEUTRO = preload("res://_assets/audio/sfx/UI/UI_Boton_Neutro.mp3")
const UI_BOTON_CONFIRMAR = preload("res://_assets/audio/sfx/UI/UI_Boton_Confirmar.mp3")

signal served_coctail(trago: Trago)
signal ingredient_selected
signal cocktail_complete
#region Inicialización

func _ready() -> void:
	ingredients.used_ingrdient.connect(_on_ingrediente_seleccionado)
	_init_new_coctail()

## Crea un nuevo trago y reinicia la UI
func _init_new_coctail() -> void:
	actual_coctail = Trago.new()
	clean_ui()
	habilitar_ingredientes_iniciales()
	deshabilitar_boton_entregar()
	

#endregion

#region Coctail functions

func _on_ingrediente_seleccionado(id: int, nombre: String) -> void:
	ingredient_selected.emit()
	if not actual_coctail.add_ingrediente(id, nombre):
		return
	
	if actual_coctail.get_cantidad() == 1:
		habilitar_ingredientes()
	
	actualizar_ui()
		
	if actual_coctail.is_completo():
		_on_trago_completo()
		print("Trago finalizado")

func _on_trago_completo() -> void:
	cocktail_complete.emit()
	print("Trago finalizado: ", actual_coctail.get_nombres_ordenados())
	bloquear_ingredientes()
	habilitar_boton_entregar()

func limpiar_trago() -> void:
	actual_coctail.reset()
	clean_ui()
	habilitar_ingredientes_iniciales()
	deshabilitar_boton_entregar()

func entregar_trago() -> void:
	if not actual_coctail.is_completo():
		push_warning("No se puede entregar un trago incompleto")
		return
	
	print("Entregando trago: ", actual_coctail)
	emit_signal("served_coctail", actual_coctail)

#endregion

#region Manejo de Ingredientes

## Habilita todos los ingredientes para que sean clickeables
func habilitar_ingredientes() -> void:
	ingredients.habilitar_todos()

func habilitar_ingredientes_iniciales() -> void:
	ingredients.habilitar_ingredientes_iniciales()

## Bloquea todos los ingredientes
func bloquear_ingredientes() -> void:
	ingredients.bloquear_todos()

#endregion

#region UI functions

func actualizar_ui() -> void:
	var nombres = actual_coctail.get_nombres_ordenados()
	var labels = obtener_labels()
	
	for i in range(labels.size()):
		if i < nombres.size():
			labels[i].text = nombres[i]
			labels[i].show()
		else:
			labels[i].text = ""
			labels[i].hide()

func clean_ui() -> void:
	var labels = obtener_labels()
	for label in labels:
		label.text = ""
		label.hide()
	
func modificar_siguiente_label(texto: String) -> void:
	var labels := obtener_labels()
	var cant_ingr = actual_coctail.get_cantidad()
	if cant_ingr >= labels.size():
		return
	labels[cant_ingr].text = texto
	print("Se agrego:",texto)

	
func obtener_labels() -> Array[Label]:
	var resultado: Array[Label] = []
	for child in drink_station.coctail_ingredients.get_children():
		if child is Label:
			resultado.append(child)
	return resultado

func habilitar_boton_entregar() -> void:
	if drink_station.has_node("Entrega"):
		drink_station.entrega.disabled = false

func deshabilitar_boton_entregar() -> void:
	if drink_station.has_node("Entrega"):
		drink_station.entrega.disabled = true

#endregion

#region Manejo del Minijuego

func habilitar_juego() -> void:
	_init_new_coctail()
	self.visible = true
	
func deshabilitar_juego() -> void:
	self.visible = false

func _on_new_try_pressed() -> void:
	limpiar_trago()
	AudioController.play_sfx(UI_BOTON_CONFIRMAR, "UI")
	
func _on_entrega_pressed() -> void:
	entregar_trago()
	AudioController.play_sfx(UI_BOTON_CONFIRMAR, "UI")

#endregion


func _on_entrega_mouse_entered() -> void:
	AudioController.play_sfx(UI_BOTON_NEUTRO, "UI")


func _on_new_try_mouse_entered() -> void:
	AudioController.play_sfx(UI_BOTON_NEUTRO, "UI")
