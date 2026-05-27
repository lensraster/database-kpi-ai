#!/usr/bin/env python3
"""Generate ER diagram PNG for UniversityDB (course_work.md / Додаток 1)."""

from __future__ import annotations

from pathlib import Path

import matplotlib.pyplot as plt
from matplotlib.patches import FancyArrowPatch, FancyBboxPatch

ROOT = Path(__file__).resolve().parent.parent
OUTPUT = ROOT / "addendums" / "erd.png"
OUTPUT_ALT = ROOT / "addendums" / "1.png"

# (name, x, y, width, height, attributes preview)
ENTITIES = {
    "Faculties": (5.0, 9.0, 2.2, 1.0, "faculty_id PK\nfaculty_name"),
    "Departments": (2.0, 7.0, 2.4, 1.1, "department_id PK\nfaculty_id FK\ndepartment_name"),
    "GroupsTable": (8.0, 7.0, 2.2, 1.1, "group_id PK\nfaculty_id FK\ngroup_name, course"),
    "Students": (8.0, 4.8, 2.2, 1.2, "student_id PK\ngroup_id FK\nsurname, name\nscholarship"),
    "Teachers": (2.0, 4.8, 2.2, 1.2, "teacher_id PK\ndepartment_id FK\ncategory, salary"),
    "Subjects": (5.0, 5.5, 2.0, 0.9, "subject_id PK\nsubject_name\nhours"),
    "Grades": (5.0, 3.2, 2.2, 1.1, "grade_id PK\nstudent_id FK\nsubject_id FK\nteacher_id FK, grade"),
    "Workload": (0.5, 2.5, 2.3, 1.1, "workload_id PK\nteacher_id FK\nsubject_id FK\nhours, academic_year"),
    "DiplomaWorks": (9.2, 2.5, 2.4, 1.1, "diploma_id PK\nstudent_id FK\nteacher_id FK\ntopic"),
    "Grades_Audit": (5.0, 0.8, 2.4, 1.0, "audit_id PK\ngrade_id\nold_grade, new_grade"),
}

# (from, to, label, style)  style: solid | dashed
RELATIONS = [
    ("Faculties", "Departments", "1 : N", "solid"),
    ("Faculties", "GroupsTable", "1 : N", "solid"),
    ("GroupsTable", "Students", "1 : N", "solid"),
    ("Departments", "Teachers", "1 : N", "solid"),
    ("Students", "Grades", "1 : N", "solid"),
    ("Subjects", "Grades", "1 : N", "solid"),
    ("Teachers", "Grades", "1 : N", "solid"),
    ("Teachers", "Workload", "1 : N", "solid"),
    ("Subjects", "Workload", "1 : N", "solid"),
    ("Students", "DiplomaWorks", "1 : N", "solid"),
    ("Teachers", "DiplomaWorks", "1 : N", "solid"),
    ("Grades", "Grades_Audit", "1 : N", "dashed"),
]


def box_center(name: str) -> tuple[float, float]:
    x, y, w, h, _ = ENTITIES[name]
    return x, y


def draw_entity(ax, name: str) -> None:
    x, y, w, h, attrs = ENTITIES[name]
    rect = FancyBboxPatch(
        (x - w / 2, y - h / 2),
        w,
        h,
        boxstyle="round,pad=0.03,rounding_size=0.08",
        linewidth=1.2,
        edgecolor="#1a365d",
        facecolor="#ebf8ff",
    )
    ax.add_patch(rect)
    ax.text(x, y + h / 2 - 0.18, name, ha="center", va="top", fontsize=9, fontweight="bold")
    ax.text(x, y - 0.05, attrs, ha="center", va="center", fontsize=6.5, family="monospace")


def draw_relation(ax, src: str, dst: str, label: str, style: str) -> None:
    x1, y1 = box_center(src)
    x2, y2 = box_center(dst)
    dx, dy = x2 - x1, y2 - y1
    dist = (dx**2 + dy**2) ** 0.5 or 1.0
    shrink = 0.55
    x1 += dx / dist * shrink * 0.35
    y1 += dy / dist * shrink * 0.35
    x2 -= dx / dist * shrink * 0.35
    y2 -= dy / dist * shrink * 0.35
    arrow = FancyArrowPatch(
        (x1, y1),
        (x2, y2),
        arrowstyle="-|>",
        mutation_scale=12,
        linewidth=1.0,
        color="#2d3748",
        linestyle="--" if style == "dashed" else "-",
        connectionstyle="arc3,rad=0.08",
    )
    ax.add_patch(arrow)
    mx, my = (x1 + x2) / 2, (y1 + y2) / 2
    ax.text(mx, my + 0.12, label, fontsize=7, ha="center", color="#4a5568", bbox=dict(boxstyle="round,pad=0.2", fc="white", ec="none", alpha=0.85))


def main() -> None:
    OUTPUT.parent.mkdir(parents=True, exist_ok=True)

    fig, ax = plt.subplots(figsize=(14, 10), dpi=150)
    ax.set_xlim(0, 12)
    ax.set_ylim(0, 10)
    ax.axis("off")
    ax.set_title("ER-діаграма бази даних UniversityDB", fontsize=14, fontweight="bold", pad=12)

    for name in ENTITIES:
        draw_entity(ax, name)
    for rel in RELATIONS:
        draw_relation(ax, *rel)

    fig.tight_layout()
    fig.savefig(OUTPUT, bbox_inches="tight", facecolor="white")
    fig.savefig(OUTPUT_ALT, bbox_inches="tight", facecolor="white")
    plt.close(fig)
    print(f"Saved: {OUTPUT}")
    print(f"Saved: {OUTPUT_ALT}")


if __name__ == "__main__":
    main()
