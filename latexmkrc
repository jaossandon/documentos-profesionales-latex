# ============================================================
#  latexmkrc - configuración de compilación del repo
#  Busca hacia arriba la carpeta estilo/ desde donde se compile,
#  así cualquier .tex del repo encuentra los paquetes propios.
# ============================================================
use Cwd;
use File::Basename;

my $raiz = getcwd();
while (! -d "$raiz/estilo" && $raiz ne dirname($raiz)) {
    $raiz = dirname($raiz);
}
ensure_path('TEXINPUTS', "$raiz/estilo//");

$pdf_mode = 1;        # compilar con pdflatex
$aux_dir  = 'build';  # auxiliares a build/, el PDF queda junto al .tex