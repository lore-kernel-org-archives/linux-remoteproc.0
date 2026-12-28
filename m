Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447461;
	b=XpKFoG03dK39HzZTu6zZjoMm+R23pcQJmWTVkOoh1uif4/acUEYCNyTiU6txwobRR/ZO
	 Y3siTouOnQn8ajJwZRNGyDX/1x+tGOH6YOJ86T5ghr3nd4UuA3LBdAXLPktSWoWDAlZxc
	 Eqlf+iun2vPg54eYCJ1N5A2xzLnFFDJRwbE73ID7BBDcZjmy/mQzyiD2GfyoBSAkR6ufc
	 uOU7D5S5KP0JTwuCzx1mHt8HPEPJKPYRKm2w6G4HA7V2hQOjQPDq59qeFffYUsbZ/+a7/
	 SqoFcrMFfhmVGgzwIu57OwBxScGWRezrtYvhN37RIm/sehAqIcDtyg1UuOp0njicdJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447461;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=95ml7vXNthD0FA+6pvqPxjc7/mFCllLyt19hi0KcNWo=;
	b=cDFlS2iDzca12FGsCPdvauYvZmlj6BotAI/wFC3uUmQsuAN1H1ei2NDU7//7bZdld/6s
	 VwK4DYJEtpLP4+2NBE4lzEwA2yPJ0GctrAmTdgtxhbFPuKVeV88IySbxQY9mKW5h/5bEa
	 FBikJeXlA9LpxZROLEOZIBzYhdarDGHDlwWnMOkHl7IJFityXK44whKDiCwBJRjI6AMYC
	 EZeyaaxfi4oYNDbNZpFjWQKV96FQtM4afliFKSuB+AHDTYUuqPlila6XFbGjtZJ8ILUKq
	 kDaHMMeC4oWtAoiH6CofwaBMLpKw+vbDucUXd75W2XiniHXJcwb/MLShDY2JuXgW2lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJxmLK80;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SZkD2N/s";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD42606A683
	for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 08:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD42606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJxmLK80;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZkD2N/s
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pSPj2618652
	for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 08:44:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=95ml7vXNthD0FA+6pvqPxjc7/mFCllLyt19
	hi0KcNWo=; b=IJxmLK80Z48Eb1rtFuhPqy0K2El5vcX94iLtqsqgjO3yEvb5CkT
	Ha54/+XyERC2llS0Owr6digcBDLHBxk7QX/1TVeahim1vF2Gr4OAnVTN/53o6YP5
	MdKz1N3vwYtQm83vSVsd3R0Z+XK4NUQvPf3WeBs7Ddx+vJIGqBbnj/8FCT4fvLsf
	luFFXBkevjXoAGi7774nn5nsQS8cG6kHn2SIqw8fll3T5SrAwbmDmuvEc1QIGaer
	iXQR2ZScz/gQGbHV6j9aFOkQRRovC/W0vLuSD0k2bPZvZbYmwiLcp8cOO4WkEvOk
	MFijLX+8hJ6cHJdByftQwNOiidUBkgd/zcQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0vhk3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 08:44:20 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38d15a426ccso4308754eec.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 00:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798447460; x=1799052260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=95ml7vXNthD0FA+6pvqPxjc7/mFCllLyt19hi0KcNWo=;
        b=SZkD2N/sobUrc+miW8ZMGogvqI4/hVzJoUY1cDSYhJr4fEeQ3d/jc2UEAH+M6gf7J9
         DlTAQo5iesac+qc+55h1woz/nFjvADmgrVsE8AfpRtwW9MBU75Xv3dl8zrL1MtC8YaOm
         BWqcCdK2oSsIGseB8EYaBsmmT5C1Il31FK3RZ1+fDuirFQ42y1+wlQAhk69c6xAxcAKJ
         a0LyoXfhCIoEmATBb6jxC6suxHCXT19rWVTi3y1d+jpUtIWc1U/xNRB2EQHAzv0N6UPg
         rhkYpFx/b9YzNMt5quy7RunTEvSSqOY15HgRa5uMQpbjdqjYAPZpwyasA1eB5oAqXpUR
         p40g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447460; x=1799052260;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=95ml7vXNthD0FA+6pvqPxjc7/mFCllLyt19hi0KcNWo=;
        b=vukEFivM8LpUJXNGjO655+Py3w5Q3Lx60QI2YFMrbTNvzmyDCqH0msCbDh2jZ+4ycc
         qd3Kar79lNmFodR/SkIkKFHnul4kADREco9mAxU/08qyWhFphZjtpv1vfVUhO+NA2hzp
         1Gj9G3/vRbjA9K1z/Vsa1fHV/9m8ORMl8nT0XAdh6N2e9XrFx9auOVLyCHrOgfs4BPHw
         5I7o2GOChlHLZRRhFCwxNVKiO/VYraehXRdFfT/vnmTThpBU6CTWTVcTjsevZ9n0oemh
         0hMryEK4mcZqVskeNv4aa6xQND6O0Tv7yg9zmQqJdznrlTDsAzwKAa4X8BjIYUSy3qOF
         Sd3w==
X-Forwarded-Encrypted: i=1; AL+hErHiqw/cvHQzgZ/5GeNlN4UsuDmdSPVRzxjkz6wjhcGblzJtvpmJ5Egz388h9LfZBT9CyyT1sYA+Th2T/VGkcnG8@vger.kernel.org
X-Gm-Message-State: AB4q+uF+vmn3xvmeGpiHmTwD3pGeod+dNwzenEyylWqEbDrK8AvlaXH6
	qPp/cN/DY1GOFbysaG4Rq8yZjlzOvJfQZSv/jc6Ur0utMDV5P9qeis8/pa6pQqFzlra+bENzl/C
	1bYw3a3V4KjlP0xZKX6xE0mY7o3CTgC0sOc/wfcMy93wOnLqTdVNoR5FG4/uqCgass2s4soe/
X-Gm-Gg: AZFdTZdRUWn1DQEb8rRg4pZsddm4SaCi6OKTf287pGnoUzBcrefvNWsscdbrhlrVPXv
	i7mNiiTuLIgpwqlaOx/ysOeSBt0rS+yZCMq4vamfGLxWVWAvqFjSeb0157gdA3Du7ke+3xrSe3/
	BsihrqjfUC6Ex8RbrGeOAr5sIiVbDAmxnZTBVmA2I0irh4kDlJAoInxLyenVLk1psvNxW+lORW1
	8NM3IW3tz29RP9K4rRq6QIW7ggwAfwtXCC0ZXMGBDwVz+082XC02vzWf1cowtDXriceTFixsNJD
	JMW9Lp4sOxgdO3FLXgzwI5dxdR8xnhJdynmcseJ0w8s+JGN3COUzyTLouVslh+zznaaLctEJKUX
	RMFMTmhGCO+le4zzrHbSIHYqMrJq9w4xAvAzCaX4yV5yt3RGDMHGG4LRtvciZMPLIlJUQL/uJp3
	c4jskAzVxe09Y5xgZUZev0C1UHZn6qN4+1Plo3QS/MtIF8UKtr
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38b148103e0mr32136833eec.4.1798447459591;
        Mon, 28 Dec 2026 00:44:19 -0800 (PST)
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38b148103e0mr32136798eec.4.1798447459072;
        Mon, 28 Dec 2026 00:44:19 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm24969432eec.10.2026.12.28.00.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:44:18 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com
Cc: swboyd@chromium.org, sibi.sankar@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v2] remoteproc: qcom_q6v5_mss: Release the QMP handle on probe failure
Date: Mon, 28 Dec 2026 00:44:16 -0800
Message-Id: <20261228084416.1684755-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b322164 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=_OlFNElW-vjv4vAap0MA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMyBTYWx0ZWRfX4H7zUhUcK7MO
 bPY2sUbvOsV8g1uE0UeUyGs02N3lminVYmSnMOxgcRXDK/DX1BI04Ti5b3V0FvgbdvHfdcbufJx
 QpgNq/3fQZ0wpTK8Nrsh+0Wn2bWn+poYl+3fhLtmWtVNN4QyAwrat2IH/qZ5VpbadO8I/OBccXc
 8Plz37FmLQm8nwth91raKSOI1yQZsD5+YcwI3QnkNyzBVYs/RD9G6i2+7B0YuujLKUntJnMPE4J
 ui+MGZuvdDU7t4/kzAzznGIhdq5isJ0ArP9UX44MZ78LjQA8qG/3cJyGjPMHYYgtMgrqEmX/3/H
 jL36aN3IDCu/jSk0NfaqoiwLieDUFirbZV1XIT+EkEoy04js/sY3PRc5suTyy2+Pwh1EzeVn5M6
 d0vUhGLxLxIdWy/qtzMnEJvZRCqPTjA8nb5NTSUAxO6eVTIOD9HVSmlvHDyFVYKI8h432U/r+Bp
 fXcr7luJG7zcz6WSXIQ==
X-Proofpoint-GUID: W67lKBRf8NKLF7z4ZiZMsmi-VWwm_2Xn
X-Proofpoint-ORIG-GUID: W67lKBRf8NKLF7z4ZiZMsmi-VWwm_2Xn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMyBTYWx0ZWRfX/KtmjSwtyNll
 BqkeudYAIyXC21imkX5rGEhi69eiSiuvfRXydDuy8hqtZZ/L7juwCsWv5z52BAii5/LxOdJWjrn
 weaLqwKI2Yf1/y3juwPdIi+n6OLk1yA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280033

q6v5_probe() calls qcom_q6v5_init(), which takes a reference on the AOSS
QMP device with qmp_get(). The reference is dropped by
qcom_q6v5_deinit(), which only q6v5_remove() calls. If the sysmon
registration or rproc_add() fails later in probe, the error path removes
the subdevices but never calls qcom_q6v5_deinit(), so the QMP reference
leaks.

Call qcom_q6v5_deinit() in the error path, after the subdevices are
removed. The earlier qcom_q6v5_init() failure jumps past it, since
qcom_q6v5_init() is responsible for releasing the reference on its own
error paths.

Fixes: c1fe10d238c0 ("remoteproc: qcom: q6v5: Use qmp_send to update co-processor load state")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Link to v1: https://lore.kernel.org/all/20261211052810.4075264-1-gopikrishna.garmidi@oss.qualcomm.com/
---
 drivers/remoteproc/qcom_q6v5_mss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/remoteproc/qcom_q6v5_mss.c b/drivers/remoteproc/qcom_q6v5_mss.c
index 0bb9c26c0460..8302fdab3fc0 100644
--- a/drivers/remoteproc/qcom_q6v5_mss.c
+++ b/drivers/remoteproc/qcom_q6v5_mss.c
@@ -2231,6 +2231,7 @@ static int q6v5_probe(struct platform_device *pdev)
 	qcom_remove_ssr_subdev(rproc, &qproc->ssr_subdev);
 	qcom_remove_smd_subdev(rproc, &qproc->smd_subdev);
 	qcom_remove_glink_subdev(rproc, &qproc->glink_subdev);
+	qcom_q6v5_deinit(&qproc->q6v5);
 detach_proxy_pds:
 	q6v5_pds_detach(qproc, qproc->proxy_pds, qproc->proxy_pd_count);
 
-- 
2.34.1

