"""Module for plot configuration"""
import matplotlib as plt

COLORS = {
    'Mkt-RF': '#DC143C',
    'SMB': '#FF8C00',
    'HML': '#EFC000',
    'RMW': '#228B22',
    'CMA': '#4169E1',
    'HiTec': '#008080',
    'Joint': '#9187C9',
    'Ref': '#000000'
}

plt.rcParams.update({
    'axes.facecolor': 'white',
    'axes.grid': True,
    'grid.alpha': 0.5,
    'axes.spines.top': False,
    'axes.spines.right': False,
    'axes.axisbelow': True,
    'lines.linewidth': 1,
    'figure.autolayout': True,
    'savefig.dpi': 300
})