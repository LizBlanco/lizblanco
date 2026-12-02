<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.util.*" %>
<%

    String[] entradas = {
        request.getParameter("valor1"),
        request.getParameter("valor2"),
        request.getParameter("valor3"),
        request.getParameter("valor4")
    };


    ArrayList<Double> valores = new ArrayList<>();
    boolean errorEntrada = false;

    for (String dato : entradas) {
        if (dato != null && !dato.trim().isEmpty()) {
            try {
                double numero = Double.parseDouble(dato.trim());
                if (numero > 0) {
                    valores.add(numero);
                } else {
                    errorEntrada = true;
                }
            } catch (NumberFormatException e) {
                errorEntrada = true;
            }
        }
    }

    // 3. Identificar la figura y calcular según la cantidad de valores válidos
    String nombreFigura = "";
    String salidaCalculos = "";

    if (errorEntrada) {
        nombreFigura = "Entrada no válida";
        salidaCalculos = "<p>Todos los valores ingresados deben ser números mayores que cero.</p>";
    } else if (valores.size() == 1) {
        // Círculo: 1 valor = radio
        double radio = valores.get(0);
        double diametro = 2 * radio;
        double circunferencia = 2 * Math.PI * radio;
        double area = Math.PI * Math.pow(radio, 2);

        nombreFigura = "Círculo";
        salidaCalculos = "<p>Radio: " + radio + "</p>"
                       + "<p>Diámetro: " + diametro + "</p>"
                       + "<p>Circunferencia: " + circunferencia + "</p>"
                       + "<p>Área: " + area + "</p>";
    } else if (valores.size() == 3) {
        // Triángulo: 3 lados en cualquier orden
        double a = valores.get(0);
        double b = valores.get(1);
        double c = valores.get(2);

        // Verificar desigualdad triangular
        if (a + b > c && a + c > b && b + c > a) {
            String tipoTriangulo;
            if (Double.compare(a, b) == 0 && Double.compare(b, c) == 0) {
                tipoTriangulo = "Equilátero";
            } else if (Double.compare(a, b) == 0 || Double.compare(a, c) == 0 || Double.compare(b, c) == 0) {
                tipoTriangulo = "Isósceles";
            } else {
                tipoTriangulo = "Escaleno";
            }

            // Fórmula
            double semiperimetro = (a + b + c) / 2.0;
            double area = Math.sqrt(semiperimetro * (semiperimetro - a) * (semiperimetro - b) * (semiperimetro - c));

            nombreFigura = "Triángulo " + tipoTriangulo;
            salidaCalculos = "<p>Lados: " + a + ", " + b + ", " + c + "</p>"
                           + "<p>Tipo de triángulo: " + tipoTriangulo + "</p>"
                           + "<p>Área (Herón): " + area + "</p>";
        } else {
            nombreFigura = "Triángulo no válido";
            salidaCalculos = "<p>Los valores ingresados no cumplen la desigualdad triangular.</p>";
        }
    } else if (valores.size() == 4) {

        Collections.sort(valores);

        if (Double.compare(valores.get(0), valores.get(3)) == 0) {
            // Cuadrado: 4 lados iguales
            double lado = valores.get(0);
            double perimetro = 4 * lado;
            double area = lado * lado;

            nombreFigura = "Cuadrado";
            salidaCalculos = "<p>Lado: " + lado + "</p>"
                           + "<p>Perímetro: " + perimetro + "</p>"
                           + "<p>Área: " + area + "</p>";
        } else if (Double.compare(valores.get(0), valores.get(1)) == 0 && Double.compare(valores.get(2), valores.get(3)) == 0) {
            // Rectángulo: dos pares de lados
            double altura = valores.get(0);
            double base = valores.get(2);
            double perimetro = 2 * (base + altura);
            double area = base * altura;

            nombreFigura = "Rectángulo";
            salidaCalculos = "<p>Base: " + base + "</p>"
                           + "<p>Altura: " + altura + "</p>"
                           + "<p>Perímetro: " + perimetro + "</p>"
                           + "<p>Área: " + area + "</p>";
        } else {
            nombreFigura = "Figura no identificada";
            salidaCalculos = "<p>Los cuatro valores no forman un cuadrado ni un rectángulo válido.</p>";
        }
    } else {
        nombreFigura = "Figura no identificada";
        salidaCalculos = "<p>Debe ingresar 1 valor (círculo), 3 valores (triángulo) o 4 valores (cuadrado o rectángulo).</p>";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Resultado</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
    <div class="contenedor">
        <h2><%= nombreFigura %></h2>
        <div class="resultado-box">
            <%= salidaCalculos %>
        </div>
        <a href="index.jsp" class="boton-volver">Volver al formulario</a>
    </div>
</body>
</html>