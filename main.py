import json
import sys
from pathlib import Path
from app.engine import InferenceEngine
from app.gui import ExpertSystemGUI


def get_base_dir() -> Path:
    if hasattr(sys, "_MEIPASS"):
        return Path(sys._MEIPASS)
    return Path(__file__).resolve().parent


def main() -> None:
    base_dir = get_base_dir()
    templates_path = base_dir / "knowledge_base" / "templates.clp"
    rules_path = base_dir / "knowledge_base" / "rules.clp"
    resources_path = base_dir / "resources" / "messages_en.json"

    with resources_path.open("r", encoding="utf-8") as file:
        resources = json.load(file)

    engine = InferenceEngine(templates_path, rules_path)
    app = ExpertSystemGUI(engine, resources)
    app.mainloop()


if __name__ == "__main__":
    main()