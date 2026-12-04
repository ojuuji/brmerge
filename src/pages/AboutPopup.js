import { Form, Stack } from 'react-bootstrap';
import packageInfo from '../../package.json';
import Popup from '../components/Popup';

export default function AboutPopup(props) {
  return (
    <Popup title="About" {...props}>
      <Stack direction='horizontal' gap='3'>
        <img alt="Logo" src={process.env.PUBLIC_URL + '/logo.svg'} width='96' height='96'/>
        <Stack className='py-1'>
          <Form.Label>{packageInfo.productName}</Form.Label>
          <Form.Text className='mt-auto'>{`Version ${process.env.REACT_APP_VERSION}`}</Form.Text>
          <Form.Text>{`Created by ${packageInfo.author}`}</Form.Text>
        </Stack>
      </Stack>
    </Popup>
  );
}
