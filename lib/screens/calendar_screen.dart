import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../models/event.dart';
import '../globals.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  final Map<DateTime, List<Event>> _events = {};

  @override
  void initState() {
    super.initState();
    _selectedDay = DateTime.now();
    
    // 샘플 이벤트 추가
    _addSampleEvents();
  }

  void _addSampleEvents() {
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day); // 시간 제거

    _events[todayDate] = [
      Event(
        id: '1',
        title: '가족 식사',
        startDate: today,
        endDate: today.add(const Duration(hours: 2)),
        companion: '엄마',
        color: '#FF6B6B',
      ),
    ];

    final tomorrow = today.add(const Duration(days: 1));
    final tomorrowDate = DateTime(tomorrow.year, tomorrow.month, tomorrow.day); // 시간 제거

    _events[tomorrowDate] = [
      Event(
        id: '2',
        title: '공원 산책',
        startDate: tomorrow,
        endDate: tomorrow.add(const Duration(hours: 1)),
        companion: '아빠',
        color: '#4ECDC4',
      ),
    ];
    
    print('샘플 이벤트 추가됨:');
    print('오늘: $todayDate - ${_events[todayDate]?.length ?? 0}개 이벤트');
    print('내일: $tomorrowDate - ${_events[tomorrowDate]?.length ?? 0}개 이벤트');
    print('전체 이벤트 맵: $_events');
  }


  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        _focusedDay = focusedDay;
      });
    }
  }

  void _showAddEventDialog(DateTime selectedDay) {
    showDialog(
      context: context,
      builder: (context) => AddEventDialog(
        selectedDay: selectedDay,
        onEventAdded: (event) {
          setState(() {
            // 시간을 제거한 날짜 키 사용
            final dayKey = DateTime(selectedDay.year, selectedDay.month, selectedDay.day);
            if (_events[dayKey] != null) {
              _events[dayKey]!.add(event);
            } else {
              _events[dayKey] = [event];
            }
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF8F0),
      body: SafeArea(
        child: Column(
          children: [
            // 캘린더 헤더
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '캘린더',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      if (_selectedDay != null) {
                        _showAddEventDialog(_selectedDay!);
                      }
                    },
                    icon: const Icon(
                      Icons.add,
                      color: Color(0xFF0000000),
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),
            
            // 캘린더
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(16),
                // boxShadow: [
                //   BoxShadow(
                //     color: Colors.black.withOpacity(0.1),
                //     blurRadius: 8,
                //     offset: const Offset(0, 2),
                //   ),
                // ],
              ),
              child: TableCalendar<Event>(
                firstDay: DateTime.utc(2020, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                onDaySelected: _onDaySelected,
                onPageChanged: (focusedDay) {
                  _focusedDay = focusedDay;
                },
                eventLoader: (day) {
                  // 시간을 제거한 날짜 키로 확인
                  final dayKey = DateTime(day.year, day.month, day.day);
                  final events = _events[dayKey] ?? [];
                  print('날짜: $day, 키: $dayKey, 이벤트 개수: ${events.length}');
                  return events;
                },
                startingDayOfWeek: StartingDayOfWeek.monday,
                calendarStyle: CalendarStyle(
                  outsideDaysVisible: true,
                  weekendTextStyle: const TextStyle(
                    color: Color(0xFF6B6B6B),
                  ),
                  defaultTextStyle: const TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                  selectedTextStyle: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  todayTextStyle: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  selectedDecoration: BoxDecoration(
                    color: AppGlobals.primaryDarkColor,
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(5),

                  ),
                  todayDecoration: BoxDecoration(
                    color: AppGlobals.primaryColor.withOpacity(0.7),
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: AppGlobals.primaryDarkColor, width: 2)
                  ),
                  // 이벤트가 있는 날짜에 주황색 배경 추가
                  defaultDecoration: BoxDecoration(
                    color: Color(0xFFFEE8CD),
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(5)
                  ),
                  // 주말에도 동일한 스타일 적용
                  weekendDecoration: BoxDecoration(
                    color: Color(0xFFFEE8CD),
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(5)
                  ),
                  markersMaxCount: 1,
                  markerDecoration: BoxDecoration(
                    color: Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                ),
                calendarBuilders: CalendarBuilders(
                  // 이벤트가 있는 날짜에 주황색 배경 추가
                  defaultBuilder: (context, day, focusedDay) {
                    final dayKey = DateTime(day.year, day.month, day.day);
                    final hasEvents = _events[dayKey]?.isNotEmpty ?? false;
                    
                    if (hasEvents) {
                      return Container(
                        margin: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.3),
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(5)
                        ),
                        child: Center(
                          child: Text(
                            '${day.day}',
                            style: const TextStyle(
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    }
                    return null; // 기본 스타일 사용
                  },
                ),
                headerStyle: HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                  titleTextStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    backgroundColor: Color(0xFFFEE8CD),
                  ),
                  leftChevronIcon: const Icon(
                    Icons.chevron_left,
                    // color: AppGlobals.primaryColor,
                  ),
                  rightChevronIcon: const Icon(
                    Icons.chevron_right,
                    // color: AppGlobals.primaryColor,
                  ),
                ),
                daysOfWeekStyle: const DaysOfWeekStyle(
                  weekdayStyle: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                  weekendStyle: TextStyle(
                    color: Color(0xFF6B6B6B),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // 선택된 날짜의 이벤트 목록
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                  // boxShadow: [
                  //   BoxShadow(
                  //     color: Colors.black.withOpacity(0.1),
                  //     blurRadius: 8,
                  //     offset: const Offset(0, 2),
                  //   ),
                  // ],
                ),
                child: Builder(
                  builder: (context) {
                    // 선택된 날짜의 이벤트 리스트를 직접 가져오기
                    final selectedDate = _selectedDay ?? DateTime.now();
                    final dayKey = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                    final eventsForDay = _events[dayKey] ?? [];
                    
                    print('선택된 날짜: $selectedDate');
                    print('날짜 키: $dayKey');
                    print('이벤트 개수: ${eventsForDay.length}');
                    print('이벤트들: $eventsForDay');
                    
                    if (eventsForDay.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.event_note,
                              size: 48,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 16),
                            Text(
                              '${selectedDate.month}월 ${selectedDate.day}일에는 일정이 없습니다',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: eventsForDay.length,
                      itemBuilder: (context, index) {
                        final event = eventsForDay[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppGlobals.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: AppGlobals.primaryColor.withOpacity(0.3),
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 4,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: AppGlobals.primaryColor,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      event.title,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${event.startDate.hour.toString().padLeft(2, '0')}:${event.startDate.minute.toString().padLeft(2, '0')} - ${event.endDate.hour.toString().padLeft(2, '0')}:${event.endDate.minute.toString().padLeft(2, '0')}',
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 14,
                                      ),
                                    ),
                                    Text(
                                      '동행: ${event.companion}',
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
            
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class AddEventDialog extends StatefulWidget {
  final DateTime selectedDay;
  final Function(Event) onEventAdded;

  const AddEventDialog({
    super.key,
    required this.selectedDay,
    required this.onEventAdded,
  });

  @override
  State<AddEventDialog> createState() => _AddEventDialogState();
}

class _AddEventDialogState extends State<AddEventDialog> {
  final _titleController = TextEditingController();
  final _companionController = TextEditingController();
  DateTime _startTime = DateTime.now();
  DateTime _endTime = DateTime.now().add(const Duration(hours: 1));

  @override
  void dispose() {
    _titleController.dispose();
    _companionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        '${widget.selectedDay.month}월 ${widget.selectedDay.day}일 일정 추가',
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: '일정 이름',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.event),
              ),
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                      labelText: '시작 시간',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.access_time),
                    ),
                    readOnly: true,
                    onTap: () async {
                      final time = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.fromDateTime(_startTime),
                      );
                      if (time != null) {
                        setState(() {
                          _startTime = DateTime(
                            widget.selectedDay.year,
                            widget.selectedDay.month,
                            widget.selectedDay.day,
                            time.hour,
                            time.minute,
                          );
                        });
                      }
                    },
                    controller: TextEditingController(
                      text: '${_startTime.hour.toString().padLeft(2, '0')}:${_startTime.minute.toString().padLeft(2, '0')}',
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                      labelText: '종료 시간',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.access_time),
                    ),
                    readOnly: true,
                    onTap: () async {
                      final time = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.fromDateTime(_endTime),
                      );
                      if (time != null) {
                        setState(() {
                          _endTime = DateTime(
                            widget.selectedDay.year,
                            widget.selectedDay.month,
                            widget.selectedDay.day,
                            time.hour,
                            time.minute,
                          );
                        });
                      }
                    },
                    controller: TextEditingController(
                      text: '${_endTime.hour.toString().padLeft(2, '0')}:${_endTime.minute.toString().padLeft(2, '0')}',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            TextField(
              controller: _companionController,
              decoration: const InputDecoration(
                labelText: '동행할 사람',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
                hintText: '가족 구성원을 선택하세요',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('취소'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_titleController.text.isNotEmpty) {
              final event = Event(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                title: _titleController.text,
                startDate: _startTime,
                endDate: _endTime,
                companion: _companionController.text.isNotEmpty 
                    ? _companionController.text 
                    : '혼자',
                color: '#FF6B6B',
              );
              widget.onEventAdded(event);
              Navigator.pop(context);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppGlobals.primaryColor,
            foregroundColor: Colors.white,
          ),
          child: const Text('추가'),
        ),
      ],
    );
  }
}