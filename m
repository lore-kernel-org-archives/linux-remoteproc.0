Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966897;
	b=ceXeuznCz2zlEEcJ8/YNmMrLDF0cia8hmq9SaUV2eXgTOmXyNb1VCDxkPl4kI+xnh2NW
	 K1LUksC2j76Y7AgkFL1QABdgdtHUuABqYxfcmyusN3dtcv5e573x9yEbcPc4yWLyjxZzI
	 1kpj8vwaRfdB66F0sM6SIX88bUxLT4v4IiSogHALGC8LNUdw2/EnE5T2FbD7otIJi0auZ
	 X6CpdpukuqepQuVTwHcBh0Ame982cT5dBMBZwIklAwWJ+DlNQCHyivkuUwYM11JkAfLsV
	 hpIuxz4jmv3QgY8A9Fne5DdkdTPbUMpSOhe0AfbwAH0M9Q3CQS7bSv5JVTUkR0VR0bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WRK0C09fQEdchOw01izdoXAQ/XcSxO0Do14wrRfDh58=;
	b=Jp5k4r2hyopFjyWDDwpdKaJdPt7yAbvxr0y0qVPrsjTW6ZzYnaNs0jp3qIathp+nJ5D/
	 0YGmHI2g4CGu/UMCzUfG19LgNVsc2nMqF9Pi3nqD9G8faxq++QBTP/QaAPKx9aOgqAe9D
	 dHVhwo3goWB1OMMXq7HzFZfwKpPKuL/bK15p3cHA8rhVf6LDbvGDqQ6F1v4k7OI1Un7Dg
	 29bgvDYcV0CcICU8RnA/96hw5rYXNtxumjLtiehe0esL8yYS0PbG+gpXBSRPZ1tz0zJBA
	 5n82IwwOyF56QqI3n+8+qfrTONW7hBYoCKdAj0vl9lwu6cu6u1cQVII+l/YuWv7opYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9KUs5aB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvlolidS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C80606A325
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 05:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C80606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9KUs5aB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvlolidS
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uMEE2975536
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 05:28:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=WRK0C09fQEdchOw01izdoXAQ/XcSxO0Do14
	wrRfDh58=; b=j9KUs5aBcQy9u6sMDXSvsRxqSe03Bv6BnhC4JSNDMVstpnB/4gq
	69YsS39JTWnI4G4sUUuAO3IXUy3JBD+Cj9/8NfQbQIBPYMh05kpfhPs/okYduFwp
	MwM5yEzwTrEHCFZdHm9fXjeqZucrJTzJmzS35qR3cHj+OB+rYoSIDHTWfgk4cyql
	N3rr4mpvufDNvmTAkXnU9VDgn32oUcQoXp8ujbfn9qLZHAznwRb+F2xhioMdf36/
	3M7cKe0kMVBgUCSLcf2iV8hxfhcDq+RD2dCA113ICNcdcV20cJ/0NH9kV+zuf8e5
	wFsSvkaRuVj/veUJMqhZ15pAC5udJ3A4Dsg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hd9s4d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 05:28:16 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f052777c7cso7341295ad.0
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 21:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796966895; x=1797571695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WRK0C09fQEdchOw01izdoXAQ/XcSxO0Do14wrRfDh58=;
        b=OvlolidSQmTjGj6sVkq1xPXnLFa1KZYiR1NbYK6VAMy2YSUUPF699vvCdHtTtctsKM
         Yo33/IwEVU4j7mAGpG+jqyACbk/6rUsIZeeKXbHVF4TOhdbsecndsfM4g5mTgPi/EdoH
         ZWeJHAZGRZEh/wEmsKJuW6/gORhuahOoF+3cnWpqYcpnC0CTc1fJwzEbF2DiZrlARw6H
         dqIgXbMqzD6n2AApT7VHMdIflIWfxjG7SoQvnFVSespyZUaKncJCRIRBd2bQd2mOSCXx
         xyeHWEoWRSyXOSb6rV0UM5IdFSkntYSnfw6+qC97XKx7r4j1lSDOVkHXpOfG+yYvM/5k
         pwfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966895; x=1797571695;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WRK0C09fQEdchOw01izdoXAQ/XcSxO0Do14wrRfDh58=;
        b=EMGHr4PD2OIv6SumiZvPj1doNjuNFPmDGaj5riQbMZFv3Zc2WOv6b0mApGo5i/9gpA
         hYZVTmPX2IfS/scn7YbQj4GajprYdefcGItgtHNTueiiA9rZTqyS6+kV73UrS2dn9fNt
         U9f26+53crk2DZu786w11Haxw16KcNR4iNZrHcgjhDb8MSTj/YrqDVtYQX+JU1nJWN+g
         JQRtEZKDYs0v5TvEQPsWbxjy9g34PTxWsWA83IDN749rZQRn1rvih96L2crLrOVF49TQ
         nb3x6/RnQEzeyj27RDiQBl5v1UgHwge5SMgb021Fs0cs2s6FD19UeFCgxgiIbcT4IWaJ
         3ufw==
X-Forwarded-Encrypted: i=1; AL+hErGKmqlOG9U5qDwybvRfgL6S8f1vrd5uOqi5apt+jvTRhrNgVH6HTviajNv/KW7h82dAzCPSGaZ9MDZGG5ueBRpo@vger.kernel.org
X-Gm-Message-State: AB4q+uGGe/VZrAAQ/tWsbgKsTMIkE+u0QGGaONEbJkV29GN89hrcy9nq
	gZXrfN+ITEoKjLPDeAtGGeCVg/yvygYETchxEpKlsZstqJ+USKeNybNz8/i/wVL1Rf0b5zwdn42
	mSxHcrq89hF/eU46OQvtcBIzM8jcQX4prWTqmN7tLbsR3YKJrCKk5STfZq8oGfIsOAIccO7H3
X-Gm-Gg: AZFdTZcAPVkT34FfEzWE5+8vAeWTxACMbmGnocDoGZHbfYgfLuSqMoyU2uJQSB+t0cP
	bNAj+ZzZveJ3FvchobFz86iv/FFEDYUaVlEa6raiOB+aEzl1Js/XtPFFk0hPMxWPN1RqbUqXvM4
	LOf7AqAEgM77tCLj/8v0raO33UYf0KEPHk3oSX3CZVjZWyVW+e3Hetrty+yLrqyNdK4t5/89L20
	puxFvVceONILJTgJA7dozy+M4D7nYsIwWb87OlnluQeNgtmD4FnWEIWj0umhV9PmiglczW2FqCC
	f2LXNKkirBtLFFkTrcFlNBYjEDuHka8Rc2C/urq7X60FlFz4gtl29ArK1LxHl8n/Ehk4RZAGC5m
	AGsRw7DrRhIt7HoJgZjWXW9fDy2PXqPX90303ge6dYCDm/fEzCc90BBFOGBpu9H6hMxzSOO3/dr
	3qFYzY0lQBYseNFU7uKYk7REEe4AjYexffVnjq9g==
X-Received: by 2002:a17:903:19c8:b0:2e9:b7ca:cd5e with SMTP id d9443c01a7336-2f47bb194f7mr17067485ad.62.1796966894578;
        Thu, 10 Dec 2026 21:28:14 -0800 (PST)
X-Received: by 2002:a17:903:19c8:b0:2e9:b7ca:cd5e with SMTP id d9443c01a7336-2f47bb194f7mr17067345ad.62.1796966894173;
        Thu, 10 Dec 2026 21:28:14 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990914sm7769035ad.27.2026.12.10.21.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:28:13 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com
Cc: sibi.sankar@oss.qualcomm.com, swboyd@chromium.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] remoteproc: qcom_q6v5_mss: Release the QMP handle on probe failure
Date: Thu, 10 Dec 2026 21:28:10 -0800
Message-Id: <20261211052810.4075264-1-gopikrishna.garmidi@oss.qualcomm.com>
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
X-Proofpoint-GUID: SXQUQjtWBK1B4weH7pj-vFldO9AOAgWV
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1b89f0 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=_OlFNElW-vjv4vAap0MA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: SXQUQjtWBK1B4weH7pj-vFldO9AOAgWV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfXx8xBnSNh8s85
 E5eHpxz8g7gjqqkjeHduVnZZRqQzh7VmW3JcYVUFiSdgaFkcZw2ZIYEyYUaZZ5dwVdgGRXaFKQA
 TOpsTzvssNWfiA12R3Bhf3AeGGwGH1LOEiXhkiF5bu7cm2Uf7c/jvIFUnGEkXgKvA7qGask8PB5
 kmwYFWJXsoxuO26KivJyNKDujUQQQPKNf7qMYd5SHVJIoApA8vRdpGxyvEnKMlsyFVCnYz5rKmI
 8g1xl902vkVNcQlPjF1gbN15eGi/BA66rFe1DvN3NIwFdL4tEITx9hpV/t9y/IwS3tnOmiSiYXN
 GDZB9ooZaajxSvN/Uytd72Rbeklvd2v5Uj8Fp+rT67me+YN3rS7TzdZI009Z9ZCPlsdxnKgpV+v
 U/WP8PaLG6EFWzNg363NBjWQ/MNIAlTEMbaHNhZUFBoWt7kBgLbO3oDCCHUf9MyvXJDStpcJUZx
 FiPYcX2+yGfEvIB19hQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX/JZohDaBscDv
 sVaLy2NVHSLTIcxuTZqoILTYZPN+hM582w2sT8MZdCDk4T5hb/GXwTiQGhTtLfmsLi4AHo/G33A
 Yeay3PyuBVA+yG0E21Nu8E1WYCeOYC0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021

q6v5_probe() calls qcom_q6v5_init(), which takes a reference on the AOSS
QMP device with qmp_get(). The reference is dropped by
qcom_q6v5_deinit(), which only q6v5_remove() calls. If the sysmon
registration or rproc_add() fails later in probe, the error path removes
the subdevices but never calls qcom_q6v5_deinit(), so the QMP reference
leaks.

Call qcom_q6v5_deinit() in the error path, after the subdevices are
removed. The earlier qcom_q6v5_init() failure jumps past it, as init
doesn't hold the reference when it fails.

Fixes: c1fe10d238c0 ("remoteproc: qcom: q6v5: Use qmp_send to update co-processor load state")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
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

