import QtQuick 2.7
import Ubuntu.Components 1.3

MainView {
    applicationName: "com.yourname.cgpa"
    width: units.gu(45)
    height: units.gu(80)

    Page {
        id: mainPage
        header: PageHeader {
            id: pageHeader
            title: "CGPA Calculator"
        }

        property string cgpaResult: "CGPA: --"
        property string percentageResult: "Percentage: --"
        property string overallGrade: ""
        property string errorText: ""

        function getGradePoint(marks) {
            if (marks <= 39) return 0
            if (marks <= 45) return 4
            if (marks <= 50) return 5
            if (marks <= 60) return 6
            if (marks <= 70) return 7
            if (marks <= 80) return 8
            if (marks <= 90) return 9
            return 10
        }

        function getGrade(marks) {
            if (marks <= 39) return "F"
            if (marks <= 45) return "P"
            if (marks <= 50) return "C"
            if (marks <= 60) return "B"
            if (marks <= 70) return "B+"
            if (marks <= 80) return "A"
            if (marks <= 90) return "A+"
            return "O"
        }

        function calculateCGPA() {
            var totalCredits = 0
            var totalPoints = 0
            mainPage.errorText = ""

            var marksList = [
                m0.text, m1.text, m2.text, m3.text, m4.text,
                m5.text, m6.text, m7.text, m8.text
            ]
            var creditsList = [
                c0.text, c1.text, c2.text, c3.text, c4.text,
                c5.text, c6.text, c7.text, c8.text
            ]

            for (var i = 0; i < 9; i++) {
                var marks = parseInt(marksList[i])
                var credits = parseInt(creditsList[i])

                if (isNaN(marks) || isNaN(credits)) {
                    mainPage.errorText = "Fill all 9 subjects properly."
                    mainPage.cgpaResult = "CGPA: --"
                    mainPage.percentageResult = "Percentage: --"
                    mainPage.overallGrade = ""
                    return
                }

                if (marks < 0 || marks > 100) {
                    mainPage.errorText = "Marks must be 0 to 100."
                    return
                }

                totalPoints += getGradePoint(marks) * credits
                totalCredits += credits
            }

            var cgpa = totalPoints / totalCredits
            var percentage = cgpa * 9.56

            mainPage.cgpaResult = "CGPA: " + cgpa.toFixed(2)
            mainPage.percentageResult = "Percentage: " + percentage.toFixed(2) + "%"
            mainPage.overallGrade = getGrade(Math.round(percentage))
        }

        Flickable {
            anchors {
                top: pageHeader.bottom
                left: parent.left
                right: parent.right
                bottom: parent.bottom
            }
            contentHeight: col.height + units.gu(4)
            clip: true

            Column {
                id: col
                width: parent.width
                padding: units.gu(2)
                spacing: units.gu(1)

                Row { spacing: units.gu(1)
                    Label { text: "S1"; width: units.gu(3) }
                    TextField { id: m0; placeholderText: "Marks"; width: units.gu(16); inputMethodHints: Qt.ImhDigitsOnly }
                    TextField { id: c0; placeholderText: "Credits"; width: units.gu(10); inputMethodHints: Qt.ImhDigitsOnly }
                }
                Row { spacing: units.gu(1)
                    Label { text: "S2"; width: units.gu(3) }
                    TextField { id: m1; placeholderText: "Marks"; width: units.gu(16); inputMethodHints: Qt.ImhDigitsOnly }
                    TextField { id: c1; placeholderText: "Credits"; width: units.gu(10); inputMethodHints: Qt.ImhDigitsOnly }
                }
                Row { spacing: units.gu(1)
                    Label { text: "S3"; width: units.gu(3) }
                    TextField { id: m2; placeholderText: "Marks"; width: units.gu(16); inputMethodHints: Qt.ImhDigitsOnly }
                    TextField { id: c2; placeholderText: "Credits"; width: units.gu(10); inputMethodHints: Qt.ImhDigitsOnly }
                }
                Row { spacing: units.gu(1)
                    Label { text: "S4"; width: units.gu(3) }
                    TextField { id: m3; placeholderText: "Marks"; width: units.gu(16); inputMethodHints: Qt.ImhDigitsOnly }
                    TextField { id: c3; placeholderText: "Credits"; width: units.gu(10); inputMethodHints: Qt.ImhDigitsOnly }
                }
                Row { spacing: units.gu(1)
                    Label { text: "S5"; width: units.gu(3) }
                    TextField { id: m4; placeholderText: "Marks"; width: units.gu(16); inputMethodHints: Qt.ImhDigitsOnly }
                    TextField { id: c4; placeholderText: "Credits"; width: units.gu(10); inputMethodHints: Qt.ImhDigitsOnly }
                }
                Row { spacing: units.gu(1)
                    Label { text: "S6"; width: units.gu(3) }
                    TextField { id: m5; placeholderText: "Marks"; width: units.gu(16); inputMethodHints: Qt.ImhDigitsOnly }
                    TextField { id: c5; placeholderText: "Credits"; width: units.gu(10); inputMethodHints: Qt.ImhDigitsOnly }
                }
                Row { spacing: units.gu(1)
                    Label { text: "S7"; width: units.gu(3) }
                    TextField { id: m6; placeholderText: "Marks"; width: units.gu(16); inputMethodHints: Qt.ImhDigitsOnly }
                    TextField { id: c6; placeholderText: "Credits"; width: units.gu(10); inputMethodHints: Qt.ImhDigitsOnly }
                }
                Row { spacing: units.gu(1)
                    Label { text: "S8"; width: units.gu(3) }
                    TextField { id: m7; placeholderText: "Marks"; width: units.gu(16); inputMethodHints: Qt.ImhDigitsOnly }
                    TextField { id: c7; placeholderText: "Credits"; width: units.gu(10); inputMethodHints: Qt.ImhDigitsOnly }
                }
                Row { spacing: units.gu(1)
                    Label { text: "S9"; width: units.gu(3) }
                    TextField { id: m8; placeholderText: "Marks"; width: units.gu(16); inputMethodHints: Qt.ImhDigitsOnly }
                    TextField { id: c8; placeholderText: "Credits"; width: units.gu(10); inputMethodHints: Qt.ImhDigitsOnly }
                }

                Button {
                    text: "Calculate CGPA"
                    width: col.width - units.gu(4)
                    color: UbuntuColors.orange
                    onClicked: mainPage.calculateCGPA()
                }

                Rectangle {
                    width: col.width - units.gu(4)
                    height: units.gu(14)
                    radius: units.gu(1)
                    color: "#1C1C1C"

                    Column {
                        anchors.centerIn: parent
                        spacing: units.gu(0.8)

                        Label {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: mainPage.cgpaResult
                            font.pixelSize: units.gu(4)
                            color: "white"
                            font.bold: true
                        }
                        Label {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: mainPage.percentageResult
                            font.pixelSize: units.gu(2)
                            color: "#AAAAAA"
                        }
                        Label {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: mainPage.overallGrade
                            font.pixelSize: units.gu(2.5)
                            color: UbuntuColors.orange
                            font.bold: true
                        }
                    }
                }

                Label {
                    text: mainPage.errorText
                    color: "red"
                    wrapMode: Text.Wrap
                    width: col.width - units.gu(4)
                    visible: mainPage.errorText !== ""
                }
            }
        }
    }
}
