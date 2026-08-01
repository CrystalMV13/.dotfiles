from IPython.display import HTML, display

# CSS injection to fix widgets in dark mode on VSCodium/VSCode
display(
    HTML("""
<style>
    .cell-output-ipywidget-background { background-color: transparent !important; }
    :root { --jp-widgets-color: var(--vscode-editor-foreground); }
    /* Add any other custom CSS rules here */
</style>
""")
)
