from pathlib import Path
import re

repo = Path("Amethyst-Android")
if not repo.exists():
    raise SystemExit("Pasta Amethyst-Android não encontrada.")

# Atualiza somente o rótulo visível em recursos Android, sem tocar em avisos/licenças.
candidates = list(repo.glob("app_pojavlauncher/src/main/res/values*/strings.xml"))
changed = 0
for path in candidates:
    try:
        content = path.read_text(encoding="utf-8")
    except (UnicodeDecodeError, OSError):
        continue
    new = re.sub(
        r'(<string\s+name=["\'](?:app_name|application_name)["\']\s*>).*?(</string>)',
        r'\1NOVER CRAFT\2',
        content,
        flags=re.DOTALL
    )
    if new != content:
        path.write_text(new, encoding="utf-8")
        changed += 1

# Caso o nome esteja diretamente no manifest, altera apenas o atributo label literal.
manifest = repo / "app_pojavlauncher/src/main/AndroidManifest.xml"
if manifest.exists():
    content = manifest.read_text(encoding="utf-8")
    new = re.sub(r'android:label="Amethyst"', 'android:label="NOVER CRAFT"', content)
    if new != content:
        manifest.write_text(new, encoding="utf-8")
        changed += 1

print(f"Personalização aplicada em {changed} arquivo(s).")
print("Se o nome continuar Amethyst, localize o recurso app_name no projeto e ajuste manualmente.")
