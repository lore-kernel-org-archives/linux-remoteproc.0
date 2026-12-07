Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660214;
	b=PrntTEckApZSE8m8W+is4QwWp9VqEyZ1xjCpCVdqLmtXrO1VYJlDIK+Qg/N55BHqbv4C
	 Ta8cJO3aC0stu83b7O6dVoCMzz/vpsrZB9xdoegQcLYO+HuCCAnGmujOvIs0gCAQY93mP
	 HWZY22p1JU6oDBnvWo6ywvV86kYkOdDkE1fB2yhTSRhAe/uM3Xz1OUZXA7CL/jqOGhu39
	 hRPQDxAIIY0EWdhCybwnN6eSiIMRJVxwAz2YydEynyaZqN/rTrqISr/LjRii4J/qzndnx
	 KMIxAE9XqgD/sGfDoupJfb6xgNNYk64X5hRjUn+hu52t+QYK33gW7dMQU4kFSKf/YEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SsAqMywkzmMfB7AQzRW1C5yZM7+fJIJB2ipFFujHG/g=;
	b=MzfHfNIblq311RzdhKfzrDXGJuV4W3LztaC9RCrlkU2BppcCbPhpR5WROwq29Z8dZTOb
	 w8yDIYMR8CRgDEyLFKB2oZWtGT5BKGoX9mll8QZFvfapyCJtJwulcJHu2kKFWLeSnaFbQ
	 2LkBozw3VnGt5tmHDsBONaoKDpRAVbCpBAQXjV5kGgIGCb4Q9YcsXdtjbQLCzV1CteRF9
	 N4ZXMP0Gn1RA4oKPqkbWA1sGpFxKGhKvVG1kAeZxWllwOTn6d3PhDfTJqTwl+I7m/hU3C
	 6ZhpPr/K7NpJ2kdY6idngM1mm3Pu6rWfCFqFgCwwOhdz38YYHH1eftJYBpW2zTRmQCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kDBdX369;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sb8k10p+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D57606A31D
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 16:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kDBdX369;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sb8k10p+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVAna3079991
	for <linux-remoteproc@vger.kernel.org>; Mon, 7 Dec 2026 16:16:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=SsAqMywkzmMfB7AQzRW1C5
	yZM7+fJIJB2ipFFujHG/g=; b=kDBdX369XGBlUqAMAY5bKmEvZMw9SzBY9cjeIm
	MVsXFgnWk4+lxnpMxQCXuAtrEujqAzcqJiynH4kJeaVl48bu0/t4szfdUUE3b6Lx
	MqIwAWqDzJn7MzMJ7YjpCK5BxqPviNnVHm8cBehiVGkOmuCuh58YPnsfPyQGTsHD
	5GJmjFGZ62F26w6Hs2tATCVc90yd1osjFdRXZw+mMCquqqWWKuSlIc2jr0/9OQdu
	uC2inWOmZrmkB1ewjdEMOUYVR/6qw0Ry7/6aROY5oVecEkTOcJt8xlM2lGVPszBA
	knbgyJg9piCJP1bYSqGM7ngmmhgZAYvOokDQDHTKVSha13tQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0tmp7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 16:16:53 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db1ba3c4a7so177579137.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 08:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796660213; x=1797265013; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SsAqMywkzmMfB7AQzRW1C5yZM7+fJIJB2ipFFujHG/g=;
        b=Sb8k10p+tzo6sPcai5AaXISyQusB9GkYLFkko9An9YMub5VvmI4idBfnYTtwjdX7CR
         Y8sSwxu3v3KAvlH5mHrhL0T0Ihg4yZAa6SypUBmazmzpa2wM4c7R49l3qG0ZGJOLu+4c
         Tu9O+9+j5v5XvZ5u9kvB54g1bg3jPZnnVLtZyK7kNn6bavt4oY9H5ZTD9h2otQsoSzG4
         Ko7zeHzcC2x3isqAGCqrqeqCE7MvGMRVWJ4jrldnwXrXcC/h7w5WUyDjmqwOdQtEdLY5
         1+3aSmZtHLeqiU0VnxiDpZ1nsSPdQfgWYqvYjVgVl5QWG/pWpsimHtjKpAgiRDxroVpU
         4YPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660213; x=1797265013;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SsAqMywkzmMfB7AQzRW1C5yZM7+fJIJB2ipFFujHG/g=;
        b=rep4F/CbyXXiv9DgNyztdsKK3UU5yLtQto/+Ow38hMqtv5utfJWHbnJ89180XwFzPd
         /kj8khNulbYkKdPFF6Tasj3tJWI9Qm2LvFmVthJHRZUQK3oXa3fzKqRt/9I0XCTh4bA0
         B2aYGXn+KeVJMQPZe9wYPq0fAvyHHmr20O0fYZbUl+PLcrdDixBiI1LsV+31Ty1ZdY2Z
         nOF6vUNBoNaP7Pwastk14fe7G3LhyRbSwq43TOImGnysaIW+90gCQxtm3p5g2JVHp6jT
         N5GVNi8jB5iFVFj1/wieec2ng8s/UWySpjaa5YdCJv/W9uhPvoAjEvjTkrenQkz2Orlu
         SB1Q==
X-Forwarded-Encrypted: i=1; AL+hErECEdBOQLSPWelC7FtegfboCufAOCYWiKU965SQ3Vtl4gdcURDeCCJwUkG8v7ue6WD8MEB7DBSBAtBOnJyvz6qq@vger.kernel.org
X-Gm-Message-State: AB4q+uEbsyQulDF8fjB/6F6Dy1CT8mmHP4Wo88k4TikiAxV7cRqEEH/4
	MvTeiSl1264PtEI7sStRBUZ11e1n/5jVYMeRkWNYwn727iSBiZ4AzHVgabMPNcmmwKLJ0qZvNXQ
	x8mryvb30ObcRNVKvZihWFomD4uEl3+j8ZBLcouxafDkyGlvumy4q4/fOZERqJNabM3P4cv09
X-Gm-Gg: AZFdTZfd+lQ0qhUQxBB9K5p/UvWi+74HmkRoH/6+rNYAPcEb+b9iAkCmlT/3FyTR4Nb
	ZqasaGpP3Yhl+tscBFG9X7LuxS22umGZKQh43at4PHHXPL8qss/96U5x3b/HGc4qnarVRKSjuaa
	KqDCTniQKiNHq2FvsvLnkveNvX3FtVDqZhe+rjV+q1cAZebNl6lCAYCv3CbGderNohzP1peBuaM
	KI5rwEnx2vnq3f2gvxFr2QublYnp9LjIMI9Lk+1rk9AXJTrUhOSR2KyUSkTjSiW8LxJfJJvcgoo
	5firsjSiSuPWpXFXmLhnHWhdbGdalA0OI3WAcTe3hZSF7JJuXkMz8tZzx1O/TtYTzlhJCE4YtOg
	Dbp6IwSLBdhfVCTud2dnLvFkomrQXuoVzSBc/f0d+m+VNXucfvMd7vsuL8aFAu+tCKxjjE3DP2A
	nb8GVfyZF3BEBPLhMpN3v/rWIriRX8UYc1wr/Cy9XpIWSZrDQtWArGS6N/I8oXGrQAdxrAtmg3j
	xw=
X-Received: by 2002:a05:6102:32d0:b0:7db:1fa8:e374 with SMTP id ada2fe7eead31-7db1fa8ebc5mr3156817137.0.1796660212501;
        Mon, 07 Dec 2026 08:16:52 -0800 (PST)
X-Received: by 2002:a05:6102:32d0:b0:7db:1fa8:e374 with SMTP id ada2fe7eead31-7db1fa8ebc5mr3155938137.0.1796660195330;
        Mon, 07 Dec 2026 08:16:35 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ac3sm23718451f8f.13.2026.12.07.08.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:16:34 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 17:16:33 +0100
Subject: [PATCH] net: wwan: core: don't expose ports before their driver is
 ready
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-wwan-port-ready-v1-1-c20b8cc0182f@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz7WUBFEEV0EMIXHBDAE5tLRCu
 TuBjm/4/4BIwhShLQ4Q+nDkJWToRwFusmEkZJ8NRpmnNqrGfbcB10U2FLL+h+SqQZeNqsrGQa5
 WoRd/72PX/x3fw0xuuzaQ0gnOE9OOcwAAAA==
X-Change-ID: 20261207-wwan-port-ready-ec5b1390539c
To: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Stephan Gerhold <stephan@gerhold.net>,
        Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
        Liu Haijun <haijun.liu@mediatek.com>,
        Ricardo Martinez <ricardo.martinez@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: netdev@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-usb@vger.kernel.org, stable@vger.kernel.org,
        Sashiko AI <sashiko-bot@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX95ClVZsIu9e3
 5mOFtAbCPGqcupyUpECQgHOHX67dxnPh6ZP8QmwKSITtGiKDf+F56xgzpOvHfekRFD2S5CS0whh
 cZsGv6PwP4KEauLqa/7XgJJ87DSlCRFSsOulof0Gu3BUPYq5vd5ulc8LAxI4OM/dL+HZMykJgs4
 1Hg1QAMt5XyDfPeV7GumIL/J/VSduqRsbaJv0glkI56HgdcCd6l+Uvy3sr7BKMrj1611HveY0iE
 17gv8GqP9IoCdm7FZyBhnMPy98YorDXPMLnypGst8rrrOjV8gJq9uR1VfptBeNtM/KAfyV1Bk9h
 rBA2zlMijYm8v28crFSCFIlkSiJMZo3Jk09NnGnMy2t1BzsbytZWuQmN6ReyGnC9i7phfqqdP5T
 uY6DZbNxmSVfL+8z1XgL63tFCwSqklUxkeG1eHlRus/soYjFUhlIIVpYg3tMFoJmpX1/wr23aWE
 nL7pUkj5WVm3WYLDlxw==
X-Proofpoint-ORIG-GUID: R40YUAxEXIEopP-7051qzCxfVxYfFqmF
X-Proofpoint-GUID: R40YUAxEXIEopP-7051qzCxfVxYfFqmF
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16dbf5 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DP2uQqxwuCeM8S3-8aQA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX0K4t4BYkpcJR
 /56Q/3+RxODUjrTrmYDs6BUtV/y0WvGj+3yRD0SNanWyNS7vPChmAq8dmmHROSZwvOlmsvoPGVy
 Par7cQp4R1kl5H3lL0K/Q4aU28XHAJo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1011
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070054

Since it was added, wwan_create_port() registers the port device, so the
port can be opened and started before the function returns. Port drivers
only store the returned port pointer after that, and their RX and TX
completion paths read it from that field. A port opened in this window
can complete a transfer while the field is still NULL, e.g. in
mhi_wwan_ctrl:

CPU 0                               CPU 1
=====                               =====
mhi_wwan_ctrl_probe()
  port = wwan_create_port();
                                    open()
                                    write() -> mhi_wwan_ctrl_tx()
                                    mhi_ul_xfer_cb()
                                      port = mhiwwan->wwan_port;
                                      wwan_port_txon(port); // NULL deref
  mhiwwan->wwan_port = port;

All in-tree callers follow the same pattern: mhi_wwan_ctrl and cdc-wdm in
their TX completion and RX paths, rpmsg_wwan_ctrl, iosm and t7xx in their
RX paths, and wwan_hwsim in its NMEA emulator.

Add wwan_port_set_ready(), which the driver calls once it has finished
setting up the port. Until then, opening the port fails with -EAGAIN and
its ADD uevent is held back, so userspace waiting for the uevent never
sees a port that is not ready.

Call wwan_port_set_ready() from all port drivers once the port driver is
ready (e.g the port pointer is stored).

Fixes: 9a44c1cc6388 ("net: Add a WWAN subsystem")
Cc: stable@vger.kernel.org
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-417e8399-9176-44af-a374-208edd94f882
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/net/wwan/iosm/iosm_ipc_port.c  |  3 +++
 drivers/net/wwan/mhi_wwan_ctrl.c       |  2 ++
 drivers/net/wwan/rpmsg_wwan_ctrl.c     |  2 ++
 drivers/net/wwan/t7xx/t7xx_port_wwan.c |  2 ++
 drivers/net/wwan/wwan_core.c           | 32 ++++++++++++++++++++++++++++++++
 drivers/net/wwan/wwan_hwsim.c          |  2 ++
 drivers/usb/class/cdc-wdm.c            |  2 ++
 include/linux/wwan.h                   | 14 ++++++++++++++
 8 files changed, 59 insertions(+)

diff --git a/drivers/net/wwan/iosm/iosm_ipc_port.c b/drivers/net/wwan/iosm/iosm_ipc_port.c
index 021349a78884..e8e3fe813138 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_port.c
+++ b/drivers/net/wwan/iosm/iosm_ipc_port.c
@@ -66,6 +66,9 @@ struct iosm_cdev *ipc_port_init(struct iosm_imem *ipc_imem,
 					       &ipc_wwan_ctrl_ops, NULL,
 					       ipc_port);
 
+	if (!IS_ERR(ipc_port->iosm_port))
+		wwan_port_set_ready(ipc_port->iosm_port);
+
 	return ipc_port;
 }
 
diff --git a/drivers/net/wwan/mhi_wwan_ctrl.c b/drivers/net/wwan/mhi_wwan_ctrl.c
index 387ab1bb0c41..af294c9554cc 100644
--- a/drivers/net/wwan/mhi_wwan_ctrl.c
+++ b/drivers/net/wwan/mhi_wwan_ctrl.c
@@ -374,6 +374,8 @@ static int mhi_wwan_ctrl_probe(struct mhi_device *mhi_dev,
 
 	mhiwwan->wwan_port = port;
 
+	wwan_port_set_ready(port);
+
 	return 0;
 };
 
diff --git a/drivers/net/wwan/rpmsg_wwan_ctrl.c b/drivers/net/wwan/rpmsg_wwan_ctrl.c
index cadc02fd13a4..170baeb30759 100644
--- a/drivers/net/wwan/rpmsg_wwan_ctrl.c
+++ b/drivers/net/wwan/rpmsg_wwan_ctrl.c
@@ -134,6 +134,8 @@ static int rpmsg_wwan_ctrl_probe(struct rpmsg_device *rpdev)
 
 	rpwwan->wwan_port = port;
 
+	wwan_port_set_ready(port);
+
 	return 0;
 };
 
diff --git a/drivers/net/wwan/t7xx/t7xx_port_wwan.c b/drivers/net/wwan/t7xx/t7xx_port_wwan.c
index d2529df7592a..73b894fdd537 100644
--- a/drivers/net/wwan/t7xx/t7xx_port_wwan.c
+++ b/drivers/net/wwan/t7xx/t7xx_port_wwan.c
@@ -164,6 +164,8 @@ static void t7xx_port_wwan_create(struct t7xx_port *port)
 							&wwan_ops, &caps, port);
 		if (IS_ERR(port->wwan.wwan_port))
 			dev_err(port->dev, "Unable to create WWAN port %s", port_conf->name);
+		else
+			wwan_port_set_ready(port->wwan.wwan_port);
 	}
 }
 
diff --git a/drivers/net/wwan/wwan_core.c b/drivers/net/wwan/wwan_core.c
index 7097b58dafde..0efe4b122597 100644
--- a/drivers/net/wwan/wwan_core.c
+++ b/drivers/net/wwan/wwan_core.c
@@ -47,6 +47,7 @@ static struct dentry *wwan_debugfs_dir;
 /* WWAN port flags */
 #define WWAN_PORT_TX_OFF	0
 #define WWAN_PORT_EXCLUSIVE	1
+#define WWAN_PORT_READY		2
 
 /**
  * struct wwan_device - The structure that defines a WWAN device
@@ -476,6 +477,9 @@ static int wwan_port_register_wwan(struct wwan_port *port)
 	mutex_lock(&wwan_register_lock);
 
 	__wwan_port_dev_assign_name(port, namefmt);
+
+	/* It's too early for ADD uevent, port driver may not be ready */
+	dev_set_uevent_suppress(&port->dev, true);
 	err = device_add(&port->dev);
 
 	mutex_unlock(&wwan_register_lock);
@@ -587,6 +591,9 @@ static int wwan_port_register_gnss(struct wwan_port *port)
 
 	port->gnss = gdev;
 
+	/* It's too early for ADD uevent, port driver may not be ready */
+	dev_set_uevent_suppress(&gdev->dev, true);
+
 	err = gnss_register_device(gdev);
 	if (err) {
 		gnss_put_device(gdev);
@@ -683,6 +690,26 @@ struct wwan_port *wwan_create_port(struct device *parent,
 }
 EXPORT_SYMBOL_GPL(wwan_create_port);
 
+void wwan_port_set_ready(struct wwan_port *port)
+{
+	struct device *dev;
+
+	scoped_guard(mutex, &port->ops_lock) {
+		if (test_and_set_bit(WWAN_PORT_READY, &port->flags))
+			return;
+	}
+
+	if (port->type == WWAN_PORT_NMEA)
+		dev = &port->gnss->dev;
+	else
+		dev = &port->dev;
+
+	/* announce port device availability */
+	dev_set_uevent_suppress(dev, false);
+	kobject_uevent(&dev->kobj, KOBJ_ADD);
+}
+EXPORT_SYMBOL_GPL(wwan_port_set_ready);
+
 /* Raise DTR/RTS when an AT port is first opened, as a TTY does on open.
  * Unlike a TTY the termios baud rate is not used. Called with ops_lock held.
  */
@@ -785,6 +812,11 @@ static int wwan_port_op_start(struct wwan_port *port)
 		goto out_unlock;
 	}
 
+	if (!test_bit(WWAN_PORT_READY, &port->flags)) {
+		ret = -EAGAIN;
+		goto out_unlock;
+	}
+
 	if (test_bit(WWAN_PORT_EXCLUSIVE, &port->flags) &&
 	    !capable(CAP_SYS_ADMIN)) {
 		ret = -EBUSY;
diff --git a/drivers/net/wwan/wwan_hwsim.c b/drivers/net/wwan/wwan_hwsim.c
index 34eea3edc824..92743964d8df 100644
--- a/drivers/net/wwan/wwan_hwsim.c
+++ b/drivers/net/wwan/wwan_hwsim.c
@@ -340,6 +340,8 @@ static struct wwan_hwsim_port *wwan_hwsim_port_new(struct wwan_hwsim_dev *dev,
 	debugfs_create_file("destroy", 0200, port->debugfs_topdir, port,
 			    &wwan_hwsim_debugfs_portdestroy_fops);
 
+	wwan_port_set_ready(port->wwan);
+
 	return port;
 
 err_free_port:
diff --git a/drivers/usb/class/cdc-wdm.c b/drivers/usb/class/cdc-wdm.c
index 1745d9f51a1c..0a0241c43a5f 100644
--- a/drivers/usb/class/cdc-wdm.c
+++ b/drivers/usb/class/cdc-wdm.c
@@ -946,6 +946,8 @@ static void wdm_wwan_init(struct wdm_device *desc)
 	}
 
 	desc->wwanp = port;
+
+	wwan_port_set_ready(port);
 }
 
 static void wdm_wwan_deinit(struct wdm_device *desc)
diff --git a/include/linux/wwan.h b/include/linux/wwan.h
index 23a8a8ee473d..02a5d00d034a 100644
--- a/include/linux/wwan.h
+++ b/include/linux/wwan.h
@@ -106,6 +106,9 @@ struct wwan_port_caps {
  * drvdata will be placed in the WWAN port device driver data and can be
  * retrieved with wwan_port_get_drvdata().
  *
+ * The port is not announced to user, and cannot be opened, until the caller
+ * marks it ready with wwan_port_set_ready().
+ *
  * This function must be balanced with a call to wwan_remove_port().
  *
  * Returns: a valid pointer to wwan_port on success or PTR_ERR on failure
@@ -116,6 +119,17 @@ struct wwan_port *wwan_create_port(struct device *parent,
 				   struct wwan_port_caps *caps,
 				   void *drvdata);
 
+/**
+ * wwan_port_set_ready - Allow user to use a WWAN port
+ * @port: WWAN port created with wwan_create_port()
+ *
+ * Announce the port to user and allow it to be opened. Before this call,
+ * opening the port fails with -EAGAIN. The port ops can be called as soon as
+ * this function is called, so the caller must be done setting up anything
+ * they use.
+ */
+void wwan_port_set_ready(struct wwan_port *port);
+
 /**
  * wwan_remove_port - Remove a WWAN port
  * @port: WWAN port to remove

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-wwan-port-ready-ec5b1390539c

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

