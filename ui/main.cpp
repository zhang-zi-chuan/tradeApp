#include <QApplication>
#include <QPushButton>

int main(int argc, char *argv[]) {
    QApplication a(argc, argv);
    QPushButton button("Hello Qt from VS Code!");
    button.resize(300, 100);
    button.show();
    return a.exec();
}