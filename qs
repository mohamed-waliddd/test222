/*  Part A
q1:
5 7

q2:
set

q3:
=
نستخدم = عشان نخزن قيمه جوا متغير
==
نستخدم == بما نقارن بين حاجتين ونشوف بيساوو بعض ولا لا او نسال بيه 

q4:
هي مكتبة جاهزة في سي بلس بلس بتوفر لنا حاجات متبرمجة وجاهزة للاستخدام علطول زي الفيكتورز والسيتس والالجوريزمز وبتوفر وقت ومجهود كبير بدل ما نكتب كل حاجة من الصفر

q5:
push_back()

q6:
3

q7:
-1

q8:
o(1)

q9:
break بتوقف اللوب خالص وتخرج منها
continue بتعدي اللفة الحالية وتدخل في اللفة اللي بعدها علطول
return بتوقف الفانكشن كلها وترجع القيمة وتخرج بره الدالة

q10:
pointer بيمسك عنوان متغير معين في الذاكرة بشكل مباشر
iterator عشان يسهل الحركه دي pointer وهو مبني فوق ال  set وال  vector زي ال  containers هو اداه بنستخدمها عشان نتحرك ونمر على عناصر 


Part B
q1:
Array O(1) حجمه ثابت مش بيتغير وبيسمح بالتكرار والعناصر مترتبة ورا بعض وسرعة الوصول لأي عنصر هي 
Vector O(1) حجمه مرن وبيزيد تلقائي وبيسمح بالتكرار والعناصر مترتبة وسرعة الوصول لأي عنصر هي 
Set O(log n) حجمه مرن ومش بيسمح بالتكرار خالص وكل عناصره فريدة والعناصر جواه بتكون مترتبة تلقائي حسب القيمة وسرعة الوصول لعنصر هي 

q2:
بنستخدم الفانكشن عشان نقسم الكود لأجزاء صغيرة ونمنع تكرار نفس الكود كذا مرة وده بيخلي الكود منظم وسهل نعدل عليه أو نصلح الأخطاء فيه بعدين

q3:
Complexity   هو مقياس بنعرف بيه الكود هياخد وقت قد ايه في التنفيذ وهيستهلك مساحة قد ايه من الذاكرة لما حجم البيانات يزيد
أهميتها إنها بتساعدنا نختار أفضل طريقة وأسرع حل للمشكلة عشان البرنامج يكون سريع ومش بيستهلك موارد الجهاز خصوصاً مع البيانات الكبيرة



Part C
Q1:
The error is that the loop modifies a copy of the elements rather than the original elements
 because it is not passed by reference It should be written as auto &x 
 so that the vector gets modified and the output changes


q2:
3

q3:
4



Part D
 Problem 1 :
 #include <bits/stdc++.h>
using namespace std ;
int main() {
int n;
    cin >> n;
    vector<int> v(n);
    for (int i = 0; i < n; i++) {
        cin >> v[i];
    }
    sort(v.begin(), v.end());
    int c = 1;
    for (int i = 1; i < n; i++) {
        if (v[i] == v[i - 1]) {
            c++;
        } else {
            cout << v[i - 1] << " " << c << endl;
            c = 1;
        }
    }
    if (n > 0) {
        cout << v[n - 1] << " " << c << endl;
    }
    
}

Problem 2 :
#include <bits/stdc++.h>
using namespace std ;
int main() {
    int n, q;
    cin >> n >> q;
    vector<int> a(n);
    vector<long long> pref(n + 1, 0);
    for (int i = 0; i < n; i++) {
        cin >> a[i];
        pref[i + 1] = pref[i] + a[i];
    }
    while (q--) {
        int l, r;
        cin >> l >> r;
        cout << pref[r] - pref[l - 1] << endl;
    }

}


Part E :
#include <bits/stdc++.h>
using namespace std ;

struct Student {
    int id;
    string name;
    double grade;
};

void addStudent(vector<Student> &students) {
    Student s;
    cout << "Enter ID: ";
    cin >> s.id;
    cout << "Enter Name: ";
    cin.ignore();
    getline(cin, s.name);
    cout << "Enter Grade: ";
    cin >> s.grade;
    students.push_back(s);
    cout << "Student added successfully!\n";
}

void searchStudent(const vector<Student> &students) {
    int id;
    cout << "Enter ID to search: ";
    cin >> id;
    for (int i = 0; i < students.size(); i++) {
        if (students[i].id == id) {
            cout << "Found! Name: " << students[i].name << ", Grade: " << students[i].grade << endl;
            return;
        }
    }
    cout << "Student not found\n";
}

void displayStudents(const vector<Student> &students) {
    if (students.empty()) {
        cout << "No students registered yet\n";
        return;
    }
    for (int i = 0; i < students.size(); i++) {
        cout << "ID: " << students[i].id << ", Name: " << students[i].name << ", Grade: " << students[i].grade << endl;
    }
}

void displayAverage(const vector<Student> &students) {
    if (students.empty()) {
        cout << "Average is 0\n";
        return;
    }
    double sum = 0;
    for (int i = 0; i < students.size(); i++) {
        sum += students[i].grade;
    }
    cout << "Average Grade: " << sum / students.size() << endl;
}

int main() {
    vector<Student> students;
    int choice;
    
    while (true) {
        cout << "\n1. Add Student\n2. Search Student\n3. Display All Students\n4. Display Average Grade\n5. Exit\n";
        cout << "Enter choice: ";
        cin >> choice;
        
        if (choice == 1) {
            addStudent(students);
        } else if (choice == 2) {
            searchStudent(students);
        } else if (choice == 3) {
            displayStudents(students);
        } else if (choice == 4) {
            displayAverage(students);
        } else if (choice == 5) {
            break;
        } else {
            cout << "Invalid choice try again\n";
        }
    }
    
}


*/