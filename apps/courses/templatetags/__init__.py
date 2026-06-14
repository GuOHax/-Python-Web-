from django import template

register = template.Library()


@register.filter
def get_item(dictionary, key):
    """从字典中取值：{{ my_dict|get_item:key }}"""
    if isinstance(dictionary, dict):
        return dictionary.get(key)
    return None


@register.filter
def multiply(value, arg):
    """乘法：{{ value|multiply:60 }}"""
    try:
        return int(value) * int(arg)
    except (ValueError, TypeError):
        return 0
