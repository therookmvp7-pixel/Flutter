import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

void main() => runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: EventCalendarPage(),
      ),
    );

class EventCalendarPage extends StatefulWidget {
  @override
  State<EventCalendarPage> createState() => _EventCalendarPageState();
}

class _EventCalendarPageState extends State<EventCalendarPage> {
  // Формат отображения календаря (по умолчанию - полный месяц)
  CalendarFormat _calendarFormat = CalendarFormat.month;

  // Текущий сфокусированный день (определяет, какой месяц сейчас открыт)
  DateTime _focusedDay = DateTime.now();

  // День, выбранный пользователем
  DateTime? _selectedDay;

  // Ключ - дата без времени, значение - список названий событий
  final Map<DateTime, List<String>> _events = {};

  @override
  void initState() {
    super.initState();
    // При открытии экрана сразу делаем выбранным сегодняшний день
    _selectedDay = _focusedDay;
  }

  // Обнуляем часы, минуты и секунды для корректного поиска в Map
  DateTime _normalizeDate(DateTime date) {
    return DateTime.utc(date.year, date.month, date.day);
  }

  // Список событий для дня (или пустой список)
  List<String> _getEventsForDay(DateTime day) {
    return _events[_normalizeDate(day)] ?? [];
  }

  // Форматирование даты в вид дд.мм.гггг
  String _formatDate(DateTime date) {
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');
    return '$d.$m.${date.year}';
  }

  // Диалог добавления / редактирования события.
  // Если передан index - редактируем событие, иначе добавляем новое.
  void _showEventDialog({int? index}) {
    if (_selectedDay == null) return;

    final key = _normalizeDate(_selectedDay!);
    final isEditing = index != null;
    final controller = TextEditingController(
      text: isEditing ? _events[key]![index] : '',
    );

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(isEditing ? 'Редактировать событие' : 'Новое событие'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Введите название...'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Отмена'),
          ),
          ElevatedButton(
            onPressed: () {
              final text = controller.text.trim();
              if (text.isEmpty) return;

              setState(() {
                final list = List<String>.from(_events[key] ?? []);
                if (isEditing) {
                  list[index] = text; // заменяем название
                } else {
                  list.add(text); // добавляем новое событие
                }
                _events[key] = list;
              });
              Navigator.pop(dialogContext);
            },
            child: Text(isEditing ? 'Сохранить' : 'Добавить'),
          ),
        ],
      ),
    );
  }

  // Удаление события с подтверждением
  void _confirmDeleteEvent(int index) {
    if (_selectedDay == null) return;

    final key = _normalizeDate(_selectedDay!);
    final title = _events[key]![index];

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Удалить событие?'),
        content: Text('«$title» будет удалено.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Отмена'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              setState(() {
                final list = List<String>.from(_events[key] ?? []);
                list.removeAt(index);
                if (list.isEmpty) {
                  _events.remove(key); // убираем маркер, если событий не осталось
                } else {
                  _events[key] = list;
                }
              });
              Navigator.pop(dialogContext);
            },
            child: const Text('Удалить'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedEvents = _selectedDay != null
        ? _getEventsForDay(_selectedDay!)
        : <String>[];

    return Scaffold(
      // 1. AppBar
      appBar: AppBar(title: const Text('Мой календарь'), centerTitle: true),
      body: Column(
        children: [
          // 2. Календарь
          TableCalendar<String>(
            
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _focusedDay,
            calendarFormat: _calendarFormat,
            startingDayOfWeek: StartingDayOfWeek.monday,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              if (!isSameDay(_selectedDay, selectedDay)) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              }
            },
            onFormatChanged: (format) {
              if (_calendarFormat != format) {
                setState(() {
                  _calendarFormat = format;
                });
              }
            },
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },
            eventLoader: _getEventsForDay,
            calendarStyle: CalendarStyle(
              // Текущая дата выделена
              todayDecoration: BoxDecoration(
                color: Colors.blue.shade300,
                shape: BoxShape.circle,
              ),
              // Выбранная дата
              selectedDecoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
              // Маркер-точка под днём с событиями
              markerDecoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            ),
            headerStyle: const HeaderStyle(
              formatButtonVisible: true,
              titleCentered: true,
            ),
          ),
          const Divider(height: 1),

          // 3. Выбранная дата
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              _selectedDay != null
                  ? 'Выбранная дата: ${_formatDate(_selectedDay!)}'
                  : 'Дата не выбрана',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),

          // 4. Кнопка "Добавить событие"
          ElevatedButton.icon(
            onPressed: () => _showEventDialog(),
            icon: const Icon(Icons.add),
            label: const Text('Добавить событие'),
          ),
          const SizedBox(height: 8),

          // 5. Список событий на выбранную дату
          Expanded(
            child: selectedEvents.isEmpty
                ? const Center(child: Text('На эту дату событий нет'))
                : ListView.builder(
                    itemCount: selectedEvents.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: const Icon(
                          Icons.event_note,
                          color: Colors.blue,
                        ),
                        title: Text(selectedEvents[index]),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Домашнее задание №2: редактирование
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.orange),
                              tooltip: 'Редактировать',
                              onPressed: () => _showEventDialog(index: index),
                            ),
                            // Домашнее задание №1: удаление
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              tooltip: 'Удалить',
                              onPressed: () => _confirmDeleteEvent(index),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}