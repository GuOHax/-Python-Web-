from django import template

register = template.Library()


@register.filter
def get_item(dictionary, key):
    if isinstance(dictionary, dict):
        return dictionary.get(key)
    return None


@register.filter
def unpack(val):
    """将元组/列表原样返回，用于在模板中解包多值"""
    if isinstance(val, (list, tuple)):
        return val
    return (val,)
