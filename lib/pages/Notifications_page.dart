import 'package:material_ui/material_ui.dart';
import 'package:foodapp/models/notification.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SizedBox(
        // height: MediaQuery.of(context).size.height * 0.65,
        child: Column(
          children: [
            const Text(
              'Notification',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Divider(),
            ListView.separated(
              scrollDirection: Axis.vertical,
              shrinkWrap: true,
              itemCount: notificationList.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () {},
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Icon(
                        notificationList[index].type == NotificationType.order
                            ? Icons.shopping_bag
                            : Icons.local_offer,
                      ),
                    ),
                    title: Text(notificationList[index].message),
                    subtitle: Text(
                      notificationList[index].type == NotificationType.order
                          ? 'order'
                          : 'offer',
                    ),
                    trailing: Text('${notificationList[index].date}'),
                    onTap: () {},
                  ),
                ),
              ),
              separatorBuilder: (context, index) =>
                  const Divider(thickness: 1, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
