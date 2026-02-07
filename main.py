# main.py - Android 版本（使用 Kivy）
from kivy.app import App
from kivy.uix.boxlayout import BoxLayout
from kivy.uix.button import Button
from kivy.uix.label import Label
from kivy.core.window import Window
from kivy.properties import StringProperty
import random

class MarkSixWidget(BoxLayout):
    result_text = StringProperty('')
    
    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.orientation = 'vertical'
        self.padding = 20
        self.spacing = 10
        
        # 標題
        self.add_widget(Label(
            text='[b]Mark Six Random Generator[/b]',
            font_size='24sp',
            size_hint_y=0.1,
            markup=True
        ))
        
        # 聲明
        disclaimer = '''
IMPORTANT NOTICE:
• Purely random generation
• No prediction ability
• Gamble responsibly
• Helpline: 1834 633
        '''
        self.add_widget(Label(
            text=disclaimer,
            font_size='12sp',
            size_hint_y=0.25,
            color=(1, 0.3, 0.3, 1)
        ))
        
        # 結果顯示區
        self.result_label = Label(
            text='Press button to generate',
            font_size='22sp',
            size_hint_y=0.35,
            markup=True,
            halign='center'
        )
        self.add_widget(self.result_label)
        
        # 按鈕
        btn_layout = BoxLayout(size_hint_y=0.15, spacing=10)
        
        self.generate_btn = Button(
            text='Generate Numbers',
            font_size='18sp',
            background_color=(0.2, 0.6, 1, 1),
            background_normal=''
        )
        self.generate_btn.bind(on_press=self.generate_numbers)
        
        self.clear_btn = Button(
            text='Clear',
            font_size='18sp',
            background_color=(0.8, 0.2, 0.2, 1),
            background_normal=''
        )
        self.clear_btn.bind(on_press=self.clear_results)
        
        btn_layout.add_widget(self.generate_btn)
        btn_layout.add_widget(self.clear_btn)
        self.add_widget(btn_layout)
    
    def generate_numbers(self, instance):
        """產生隨機號碼"""
        numbers = sorted(random.sample(range(1, 50), 6))
        remaining = list(set(range(1, 50)) - set(numbers))
        special = random.choice(remaining)
        
        # 格式化顯示
        result = "[b][color=333333]Winning Numbers:[/color][/b]\n\n"
        result += "[size=28sp][b]"
        result += "  ".join([f"{n:02d}" for n in numbers])
        result += "[/b][/size]\n\n"
        result += f"[b][color=FF6B6B]Special: {special:02d}[/color][/b]\n\n"
        
        # 統計
        odd_count = sum(1 for n in numbers if n % 2 == 1)
        even_count = 6 - odd_count
        total = sum(numbers)
        
        result += f"[size=14sp]Odd: {odd_count}  Even: {even_count}  Sum: {total}[/size]"
        
        self.result_label.text = result
    
    def clear_results(self, instance):
        """清除結果"""
        self.result_label.text = 'Press button to generate'

class MarkSixApp(App):
    def build(self):
        Window.clearcolor = (0.95, 0.95, 0.95, 1)
        return MarkSixWidget()

if __name__ == '__main__':
    MarkSixApp().run()
