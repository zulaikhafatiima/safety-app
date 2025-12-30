import 'package:flutter/material.dart';

class AlertsPage extends StatefulWidget {
  const AlertsPage({super.key});

  @override
  State<AlertsPage> createState() => _AlertsPageState();
}

class _AlertsPageState extends State<AlertsPage> {
  // Simulated alerts (local data)
  List<Map<String, String>> alerts = [
    {
      'title': 'Theft Reported',
      'description': 'Mobile snatching reported near Market Road.',
      'time': '5 min ago',
      'severity': 'High',
    },
    {
      'title': 'Accident Alert',
      'description': 'Road accident reported near Bus Stop.',
      'time': '20 min ago',
      'severity': 'Medium',
    },
    {
      'title': 'Suspicious Activity',
      'description': 'Unknown person reported near Park Area.',
      'time': '1 hour ago',
      'severity': 'Low',
    },
  ];

  Color getSeverityColor(String severity) {
    switch (severity) {
      case 'High':
        return Colors.red;
      case 'Medium':
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  void clearAlerts() {
    setState(() {
      alerts.clear();
    });
  }

  void refreshAlerts() {
    setState(() {
      alerts.add({
        'title': 'New Alert',
        'description': 'New safety alert received nearby.',
        'time': 'Just now',
        'severity': 'Medium',
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Community Alerts'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: refreshAlerts,
          ),
          IconButton(
            icon: const Icon(Icons.clear_all),
            onPressed: clearAlerts,
          ),
        ],
      ),
      body: alerts.isEmpty
          ? const Center(
        child: Text(
          'No alerts available',
          style: TextStyle(fontSize: 16),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: alerts.length,
        itemBuilder: (context, index) {
          final alert = alerts[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              leading: Icon(
                Icons.warning,
                color:
                getSeverityColor(alert['severity']!),
              ),
              title: Text(alert['title']!),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(alert['description']!),
                  const SizedBox(height: 4),
                  Text(
                    alert['time']!,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              trailing: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: getSeverityColor(
                      alert['severity']!)
                      .withOpacity(0.15),
                  borderRadius:
                  BorderRadius.circular(8),
                ),
                child: Text(
                  alert['severity']!,
                  style: TextStyle(
                    color: getSeverityColor(
                        alert['severity']!),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
