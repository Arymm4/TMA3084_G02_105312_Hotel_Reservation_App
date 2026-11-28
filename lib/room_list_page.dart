
import 'package:flutter/material.dart';
import 'room_type.dart';

class RoomListPage extends StatefulWidget {
  final RoomPreference preferred;
  final int guests;
  final String checkIn;

  const RoomListPage({
    super.key,
    required this.preferred,
    required this.guests,
    required this.checkIn,
  });

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  late final List<RoomType> _rooms;

  @override
  void initState() {
    super.initState();
    _rooms = buildRooms(widget.preferred);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Your Room'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF4DEE6),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text(
                    'Your Stay Details',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFA64D68),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_month,
                        color: Color(0xFFA64D68),
                      ),
                      const SizedBox(width: 10),
                      Text('Check-in ${widget.checkIn}'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(
                        Icons.people,
                        color: Color(0xFFA64D68),
                      ),
                      const SizedBox(width: 10),
                      Text('${widget.guests} guests'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Available Rooms',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Card(
              elevation: 3,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: ExpansionPanelList(
                elevation: 0,
                animationDuration:
                    const Duration(milliseconds: 400),
                expansionCallback: (index, isExpanded) {
                  setState(() {
                    _rooms[index].isExpanded = isExpanded;
                  });
                },
                children: _rooms.map((room) {
                  return ExpansionPanel(
                    canTapOnHeader: true,
                    isExpanded: room.isExpanded,
                    backgroundColor: room.isExpanded
                        ? const Color(0xFFFBE8EF)
                        : Colors.white,
                    headerBuilder: (context, isExpanded) {
                      return ListTile(
                        contentPadding: const EdgeInsets.all(14),
                        leading: CircleAvatar(
                          backgroundColor: const Color(0xFFF4DEE6),
                          child: Icon(
                            room.icon,
                            color: const Color(0xFFA64D68),
                          ),
                        ),
                        title: Text(
                          room.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      );
                    },
                    body: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        room.description,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
