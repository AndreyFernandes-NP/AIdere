import sys
from pathlib import Path
from PySide6.QtCore import QUrl
from PySide6.QtQml import QQmlApplicationEngine
from PySide6.QtGui import QGuiApplication


app = QGuiApplication(sys.argv)
engine = QQmlApplicationEngine()

ASSETS = Path(__file__).resolve().parents[1]/"assets"



engine.rootContext().setContextProperty("assetsDir", QUrl.fromLocalFile(str(ASSETS)).toString())
#primeiro usando a imagem da ervilha quando eu rodar tem que aparecer
from PySide6 import QtCore,QtWidgets,QtGui,QtQuick

qml_file= Path(__file__).resolve().parent / "Cute.qml"
engine.load(QUrl.fromLocalFile(str(qml_file)))

if not engine.rootObjects():
    sys.exit(-1)

sys.exit(app.exec())