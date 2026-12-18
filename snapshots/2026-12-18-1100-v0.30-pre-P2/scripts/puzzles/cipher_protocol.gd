class_name CipherProtocol
extends RefCounted
## Utilidades de cifrado del Cipher Protocol (GDD §9).
##
## Funciones puras y sin estado: convierten texto <-> representación cifrada
## para los niveles 1 (Binary), 2 (Hexadecimal) y 3 (César, cifrado clásico
## de sustitución). Los niveles 4 (clave pública) y 5 (hash secrets) se
## implementarán con bibliotecas criptográficas confiables, no aquí.
##
## Binary/Hex trabajan sobre los bytes UTF-8 del texto, por lo que soportan
## cualquier carácter (acentos, ñ, símbolos). César solo desplaza letras
## ASCII A-Z/a-z y deja el resto intacto.


## --- Nivel 1: Binary -------------------------------------------------------

## "HODL" -> "01001000 01001111 01000100 01001100"
static func binary_encode(text: String) -> String:
	var bytes := text.to_utf8_buffer()
	var parts: Array[String] = []
	for byte in bytes:
		parts.append(_byte_to_binary(byte))
	return " ".join(parts)


## Inversa de binary_encode. Ignora espacios extra; bytes inválidos se saltan.
static func binary_decode(code: String) -> String:
	var bytes := PackedByteArray()
	for token in code.split(" ", false):
		if token.length() != 8:
			continue
		var value := 0
		var valid := true
		for ch in token:
			value <<= 1
			if ch == "1":
				value += 1
			elif ch != "0":
				valid = false
				break
		if valid:
			bytes.append(value)
	return bytes.get_string_from_utf8()


## --- Nivel 2: Hexadecimal --------------------------------------------------

## "HODL" -> "484f444c"
static func hex_encode(text: String) -> String:
	return text.to_utf8_buffer().hex_encode()


## Inversa de hex_encode. Devuelve "" si la entrada no es hex válido.
static func hex_decode(code: String) -> String:
	var clean := code.replace(" ", "").to_lower()
	if clean.length() % 2 != 0:
		return ""
	var bytes := PackedByteArray()
	var i := 0
	while i < clean.length():
		var pair := clean.substr(i, 2)
		if not _is_hex_pair(pair):
			return ""
		bytes.append(pair.hex_to_int())
		i += 2
	return bytes.get_string_from_utf8()


## --- Nivel 3: César --------------------------------------------------------

## Desplaza las letras ASCII `shift` posiciones (admite negativos y > 26).
static func caesar_encode(text: String, shift: int) -> String:
	return _caesar_shift(text, shift)


static func caesar_decode(text: String, shift: int) -> String:
	return _caesar_shift(text, -shift)


## --- Internos ---------------------------------------------------------------

static func _byte_to_binary(byte: int) -> String:
	var bits := ""
	var value := byte
	for i in 8:
		bits = ("1" if value % 2 == 1 else "0") + bits
		value >>= 1
	return bits


static func _is_hex_pair(pair: String) -> bool:
	for ch in pair:
		if not (ch >= "0" and ch <= "9") and not (ch >= "a" and ch <= "f"):
			return false
	return true


static func _caesar_shift(text: String, shift: int) -> String:
	var result := ""
	var s := ((shift % 26) + 26) % 26
	for ch in text:
		var code := ch.unicode_at(0)
		if code >= 65 and code <= 90: # A-Z
			result += String.chr(65 + (code - 65 + s) % 26)
		elif code >= 97 and code <= 122: # a-z
			result += String.chr(97 + (code - 97 + s) % 26)
		else:
			result += ch
	return result
