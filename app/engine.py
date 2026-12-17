from pathlib import Path
import clips


class InferenceEngine:

    def __init__(self, templates_path: Path, rules_path: Path):
        self.env = clips.Environment()
        self.env.load(str(templates_path))
        self.env.load(str(rules_path))
        self.history: list[tuple[str, list[str]]] = []
        self.restart()

    def restart(self) -> None:
        self.history.clear()
        self.env.reset()
        self.env.run()

    def submit_answer(self, attribute: str, values: list[str]) -> None:
        self.history.append((attribute, values))
        self._assert_traits(attribute, values)
        self.env.run()

    def go_back(self) -> None:
        if not self.history:
            return
        self.history.pop()
        self.env.reset()
        for attr, vals in self.history:
            self._assert_traits(attr, vals)
        self.env.run()

    def can_go_back(self) -> bool:
        return len(self.history) > 0

    def _assert_traits(self, attribute: str, values: list[str]) -> None:
        tpl = self.env.find_template("trait")
        for val in values:
            tpl.assert_fact(name=clips.Symbol(attribute), value=clips.Symbol(val))

    def get_state(self) -> dict:
        for fact in self.env.facts():
            if fact.template.name == "recommendation":
                return {
                    "type": "recommendation",
                    "job": str(fact["job"]),
                }

        for fact in self.env.facts():
            if fact.template.name == "question-prompt":
                return {
                    "type": "question",
                    "id": str(fact["id"]),
                    "selection_mode": str(fact["selection-mode"]),
                    "options": [str(opt) for opt in fact["options"]],
                }

        return {"type": "empty"}