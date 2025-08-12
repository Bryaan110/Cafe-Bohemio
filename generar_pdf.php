<?php
require('fpdf186/fpdf.php');

// Recibir datos por GET
$nombre = isset($_GET['nombre']) ? urldecode($_GET['nombre']) : '';
$correo = isset($_GET['correo']) ? urldecode($_GET['correo']) : '';
$fecha = isset($_GET['fecha']) ? urldecode($_GET['fecha']) : '';
$hora = isset($_GET['hora']) ? urldecode($_GET['hora']) : '';
$personas = isset($_GET['personas']) ? urldecode($_GET['personas']) : '';

// Crear nuevo PDF
$pdf = new FPDF();
$pdf->AddPage();

// Colores para el header
$pdf->SetFillColor(255, 87, 34);  // naranja
$pdf->SetTextColor(255, 255, 255); // blanco
$pdf->SetDrawColor(255, 87, 34);
$pdf->SetLineWidth(0.3);
$pdf->SetFont('Arial', 'B', 20);

// Título centrado con fondo
$pdf->Cell(0, 15, utf8_decode('Confirmación de Reservación'), 0, 1, 'C', true);
$pdf->Ln(10);

// Texto de bienvenida
$pdf->SetFont('Arial', '', 14);
$pdf->SetTextColor(0,0,0);
$pdf->MultiCell(0, 10, utf8_decode("Gracias por reservar con nosotros, $nombre.\nAquí están los detalles de tu reservación:"), 0, 'L');
$pdf->Ln(5);

// Datos de la reservación con cuadro sombreado
$pdf->SetFillColor(240, 240, 240);
$pdf->SetFont('Arial', 'B', 12);

$pdf->Cell(50, 10, utf8_decode('Nombre:'), 1, 0, 'L', true);
$pdf->Cell(0, 10, utf8_decode($nombre), 1, 1, 'L', false);

$pdf->Cell(50, 10, utf8_decode('Correo:'), 1, 0, 'L', true);
$pdf->Cell(0, 10, utf8_decode($correo), 1, 1, 'L', false);

$pdf->Cell(50, 10, utf8_decode('Fecha:'), 1, 0, 'L', true);
$pdf->Cell(0, 10, utf8_decode(date('d-m-Y', strtotime($fecha))), 1, 1, 'L', false);

$pdf->Cell(50, 10, utf8_decode('Hora:'), 1, 0, 'L', true);
$pdf->Cell(0, 10, utf8_decode(date('h:i A', strtotime($hora))), 1, 1, 'L', false);

$pdf->Cell(50, 10, utf8_decode('Personas:'), 1, 0, 'L', true);
$pdf->Cell(0, 10, utf8_decode($personas . " persona(s)"), 1, 1, 'L', false);

$pdf->Ln(10);

// Mensaje final
$pdf->SetFont('Arial', 'I', 12);
$pdf->SetTextColor(80, 80, 80);
$pdf->MultiCell(0, 10, utf8_decode("Te esperamos con mucho gusto en nuestra cafetería.\n¡Disfruta tu experiencia!"), 0, 'C');

// Descargar PDF
$pdf->Output('D', 'Confirmacion_Reservacion_'.utf8_decode($nombre).'.pdf');

// Redirección automática después de 2 segundos
echo "<script>
    setTimeout(function() {
        window.location.href = 'index.html?reserva=ok';
    }, 2000);
</script>";
exit();
?>
