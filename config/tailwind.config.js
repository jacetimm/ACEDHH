const defaultTheme = require('tailwindcss/defaultTheme')

module.exports = {
    content: [
        './public/*.html',
        './app/helpers/**/*.rb',
        './app/javascript/**/*.js',
        './app/views/**/*.{erb,haml,html,slim}'
    ],
    theme: {
        extend: {
            fontFamily: {
                sans: ['Inter', ...defaultTheme.fontFamily.sans],
            },
            colors: {
                'ace-blue': {
                    DEFAULT: '#0047AB', // Cobalt Blue
                    50: '#E6F0FF',
                    100: '#CCE0FF',
                    200: '#99C2FF',
                    300: '#66A3FF',
                    400: '#3385FF',
                    500: '#0047AB',
                    600: '#003A8C',
                    700: '#002D6E',
                    800: '#00204F',
                    900: '#001330',
                },
                'ace-red': {
                    DEFAULT: '#D32F2F', // Material Red 700
                    50: '#FDECEC',
                    100: '#FAD9D9',
                    200: '#F5B3B3',
                    300: '#F08D8D',
                    400: '#EB6666',
                    500: '#D32F2F',
                    600: '#B71C1C',
                    700: '#8E1616',
                    800: '#651010',
                    900: '#3C0A0A',
                },
            },
        },
    },
    plugins: [
        require('@tailwindcss/forms'),
        require('@tailwindcss/aspect-ratio'),
        require('@tailwindcss/typography'),
        require('@tailwindcss/container-queries'),
    ]
}
