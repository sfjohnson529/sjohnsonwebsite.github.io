import marimo

__generated_with = "0.24.2"
app = marimo.App(width="medium")


@app.cell
def _():
    import marimo as mo

    return (mo,)


@app.cell
def _(mo):
    mo.md("""
    # Samantha Johnson

    ### Business Analytics & AI | Economics | Pyschology

    Welcome to my personal website!

    I am currently pursuing my Master of Science in
    Business Analytics & AI at Babson College. I graduated
    from Union College, where I studied Economics and
    Psychology and served as a captain of the women's
    lacrosse team.

    I am passionate about using data and analytics
    to drive meaningful business decisions.
    """)
    return


if __name__ == "__main__":
    app.run()
