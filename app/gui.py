import tkinter as tk
from tkinter import messagebox, ttk
from app.engine import InferenceEngine


class ExpertSystemGUI(tk.Tk):
    def __init__(self, engine: InferenceEngine, resources: dict):
        super().__init__()
        self.engine = engine
        self.res = resources
        self.ui_text = resources["ui"]

        self.title(self.ui_text["window_title"])
        self.geometry("620x380")
        self.minsize(520, 320)

        self.current_question_id: str | None = None
        self.current_mode: str = "single"
        self.single_var = tk.StringVar()
        self.multi_vars: dict[str, tk.BooleanVar] = {}

        self._build_layout()
        self._refresh_view()

    def _build_layout(self) -> None:
        container = ttk.Frame(self, padding=24)
        container.pack(fill=tk.BOTH, expand=True)

        ttk.Label(
            container,
            text=self.ui_text["header_title"],
            font=("Segoe UI", 16, "bold"),
            wraplength=560,
        ).pack(anchor=tk.W)

        ttk.Label(
            container,
            text=self.ui_text["header_subtitle"],
            font=("Segoe UI", 10),
            foreground="#555555",
            wraplength=560,
        ).pack(anchor=tk.W, pady=(2, 16))

        ttk.Separator(container, orient=tk.HORIZONTAL).pack(fill=tk.X, pady=(0, 16))

        self.content_frame = ttk.Frame(container)
        self.content_frame.pack(fill=tk.BOTH, expand=True)

        nav_frame = ttk.Frame(container)
        nav_frame.pack(fill=tk.X, pady=(16, 0))

        self.btn_back = ttk.Button(
            nav_frame, text=self.ui_text["btn_back"], command=self._on_back
        )
        self.btn_back.pack(side=tk.LEFT)

        self.btn_restart = ttk.Button(
            nav_frame, text=self.ui_text["btn_restart"], command=self._on_restart
        )
        self.btn_restart.pack(side=tk.LEFT, padx=(8, 0))

        self.btn_next = ttk.Button(
            nav_frame, text=self.ui_text["btn_next"], command=self._on_next
        )
        self.btn_next.pack(side=tk.RIGHT)

    def _clear_content(self) -> None:
        for widget in self.content_frame.winfo_children():
            widget.destroy()

    def _refresh_view(self) -> None:
        self._clear_content()
        state = self.engine.get_state()

        self.btn_back.config(state=tk.NORMAL if self.engine.can_go_back() else tk.DISABLED)

        if state["type"] == "question":
            self._render_question(state)
            self.btn_next.config(state=tk.NORMAL)
        elif state["type"] == "recommendation":
            self._render_recommendation(state["job"])
            self.btn_next.config(state=tk.DISABLED)
        else:
            ttk.Label(self.content_frame, text=self.ui_text["no_state_error"]).pack(anchor=tk.W)
            self.btn_next.config(state=tk.DISABLED)

    def _render_question(self, state: dict) -> None:
        self.current_question_id = state["id"]
        self.current_mode = state["selection_mode"]

        q_text = self.res["questions"].get(self.current_question_id, self.current_question_id)
        ttk.Label(
            self.content_frame,
            text=q_text,
            font=("Segoe UI", 12, "bold"),
            wraplength=560,
        ).pack(anchor=tk.W, pady=(0, 12))

        options_frame = ttk.Frame(self.content_frame)
        options_frame.pack(anchor=tk.W, fill=tk.X)

        if self.current_mode == "single":
            self.single_var.set("")
            for opt_key in state["options"]:
                label = self.res["options"].get(opt_key, opt_key)
                ttk.Radiobutton(
                    options_frame,
                    text=label,
                    value=opt_key,
                    variable=self.single_var,
                ).pack(anchor=tk.W, pady=3)
        else:
            self.multi_vars.clear()
            for opt_key in state["options"]:
                var = tk.BooleanVar(value=False)
                self.multi_vars[opt_key] = var
                label = self.res["options"].get(opt_key, opt_key)
                ttk.Checkbutton(
                    options_frame,
                    text=label,
                    variable=var,
                ).pack(anchor=tk.W, pady=3)

    def _render_recommendation(self, job_key: str) -> None:
        self.current_question_id = None
        job_label = self.res["recommendations"].get(job_key, job_key)

        ttk.Label(
            self.content_frame,
            text=self.ui_text["result_prefix"],
            font=("Segoe UI", 11),
        ).pack(anchor=tk.W, pady=(8, 6))

        ttk.Label(
            self.content_frame,
            text=job_label,
            font=("Segoe UI", 18, "bold"),
            foreground="#1B5E20",
            wraplength=560,
        ).pack(anchor=tk.W, pady=(0, 8))

    def _on_next(self) -> None:
        if not self.current_question_id:
            return

        if self.current_mode == "single":
            selected = [self.single_var.get()] if self.single_var.get() else []
        else:
            selected = [k for k, v in self.multi_vars.items() if v.get()]

        if not selected:
            messagebox.showwarning(
                self.ui_text["select_warning_title"],
                self.ui_text["select_warning_body"],
            )
            return

        self.engine.submit_answer(self.current_question_id, selected)
        self._refresh_view()

    def _on_back(self) -> None:
        self.engine.go_back()
        self._refresh_view()

    def _on_restart(self) -> None:
        self.engine.restart()
        self._refresh_view()