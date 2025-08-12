<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "cafeteria";

$conn = new mysqli($servername, $username, $password, $dbname);
if ($conn->connect_error) {
    die("Conexión fallida: " . $conn->connect_error);
}

$nombre = $_POST['nombre'];
$correo = $_POST['correo'];
$fecha = $_POST['fecha'];
$hora = $_POST['hora'];
$personas = $_POST['personas'];

// Obtener el día de la semana (0 = Domingo, 6 = Sábado)
$diaSemana = date('w', strtotime($fecha));

// Definir límite según el día
$limite = ($diaSemana == 0 || $diaSemana == 6) ? 5 : 10;

// Comprobar cantidad de reservaciones para la fecha seleccionada
$consulta = $conn->prepare("SELECT COUNT(*) as total FROM reservaciones WHERE fecha = ?");
$consulta->bind_param("s", $fecha);
$consulta->execute();
$result = $consulta->get_result()->fetch_assoc();

if ($result['total'] >= $limite) {
    echo "<script>alert('¡Cupo lleno para esta fecha! Por favor elige otro día.'); window.location.href='index.html';</script>";
    $consulta->close();
    $conn->close();
    exit();
}

$consulta->close();

// Guardar reservación si hay espacio
$stmt = $conn->prepare("INSERT INTO reservaciones (nombre, correo, fecha, hora, personas) VALUES (?, ?, ?, ?, ?)");
$stmt->bind_param("ssssi", $nombre, $correo, $fecha, $hora, $personas);

if ($stmt->execute()) {
    header("Location: generar_pdf.php?nombre=" . urlencode($nombre) . "&correo=" . urlencode($correo) . "&fecha=" . urlencode($fecha) . "&hora=" . urlencode($hora) . "&personas=" . urlencode($personas));
    exit();
} else {
    echo "Error al guardar reservación: " . $stmt->error;
}

$stmt->close();
$conn->close();
?>
