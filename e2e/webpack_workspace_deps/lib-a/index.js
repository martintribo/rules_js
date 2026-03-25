const _ = require('lodash');
const libB = require('@myorg/lib-b');
module.exports = {
    version: () => _.VERSION,
    libBVersion: () => libB.version(),
    greeting: (name) => _.join(['Hello from lib-a,', name, '(lib-b says:', libB.greeting(name) + ')'], ' '),
};
