import 'package:flutter/material.dart';
import '../models/employee_model.dart';

class MyEmployeeListView extends StatefulWidget {
  final List<EmployeeModel> employees;

  const MyEmployeeListView({super.key, required this.employees});

  @override
  State<MyEmployeeListView> createState() => _MyEmployeeListViewState();
}

class _MyEmployeeListViewState extends State<MyEmployeeListView> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: widget.employees.length,
      itemBuilder: (context, index) {
        final emp = widget.employees[index];
        return Card(
          child: ListTile(
            leading: const Icon(Icons.badge),
            title: Text(emp.fullName),
            subtitle: Text("ID: ${emp.id}\nGender: ${emp.gender}, Dept: ${emp.department}"),
            trailing: Wrap(
              spacing: 12,
              children: [
                IconButton(onPressed: (){
                  setState(() {
                    widget.employees.removeAt(index);
                  });
                }, icon: const Icon(Icons.delete),color: Colors.red,)
              ],
            ),
          ),
        );
      },
    );
  }
}
