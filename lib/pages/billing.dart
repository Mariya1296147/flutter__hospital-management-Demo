
import 'package:flutter/material.dart';
import 'package:flutter_project_hospital/route/custom_drawer_page.dart';

class BillingPage extends StatelessWidget {
  const BillingPage({super.key});

  static const Color navy = Color(0xff173B68);

  @override
  Widget build(BuildContext context) {
    final bills = [
      ['Rahim Ahmed', 'Bill ID: B-1001 | ৳ 5,000', 'Paid'],
      ['Karima Begum', 'Bill ID: B-1002 | ৳ 3,500', 'Pending'],
      ['Hasan Mahmud', 'Bill ID: B-1003 | ৳ 8,000', 'Paid'],
      ['Nusrat Jahan', 'Bill ID: B-1004 | ৳ 2,500', 'Unpaid'],
      ['Sakib Hasan', 'Bill ID: B-1005 | ৳ 4,000', 'Pending'],
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),
      appBar: AppBar(
        title: const Text('Billing'),
        backgroundColor: navy,
        foregroundColor: Colors.white,
      ),
      drawer: const CustomDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Billing Management',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 6),
          const Text('Manage hospital payments and invoices',
              style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: navy,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Total Revenue', style: TextStyle(color: Colors.white70)),
              SizedBox(height: 8),
              Text('৳ 2,50,000', style: TextStyle(
                  color: Colors.white, fontSize: 27, fontWeight: FontWeight.bold)),
              SizedBox(height: 5),
              Text('Hospital billing overview', style: TextStyle(color: Colors.white70)),
            ]),
          ),
          const SizedBox(height: 15),
          Row(children: [
            _stat('120', 'Total Bills', Colors.blue),
            const SizedBox(width: 10),
            _stat('85', 'Paid Bills', Colors.green),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            _stat('25', 'Pending', Colors.orange),
            const SizedBox(width: 10),
            _stat('10', 'Unpaid', Colors.red),
          ]),
          const SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search bill or patient...',
              prefixIcon: const Icon(Icons.search, color: navy),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text('Recent Bills',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...bills.map((b) {
            final paid = b[2] == 'Paid';
            return Card(
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xffE4EDF8),
                  child: Icon(Icons.receipt_long, color: navy),
                ),
                title: Text(b[0], style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(b[1]),
                trailing: Text(b[2], style: TextStyle(
                  color: paid ? Colors.green : Colors.orange,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                )),
              ),
            );
          }),
        ],
      ),
    );
  }

  static Widget _stat(String value, String title, Color color) {
    return Expanded(child: Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.payments, color: color),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(
            fontSize: 22, fontWeight: FontWeight.bold, color: navy)),
        Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ]),
    ));
  }
}
