Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662532;
	b=pLfqBmy1c5lSNUaDOyt8psPX1UdPGGSoj9mujG8MT+hxKNNXeeOK8+q79bx5U6O73XW3
	 +AScXRI7NgHOIS8H5FyOOHOBNQN3B5diJkgFNUJJ06CDDNHHyFmUdcybYqJ1J9kazBXua
	 8CIlUMr+8MgQNYa3qkvawKRj/xB3FR0eWS9hsczGuDZOJ4ST3ZJnRMAj3xJSNolkoNqZo
	 ei8d1OSwPHeOabYbYy7bCb8FVUxb1rwkaER7t70F89m/yVWCi9TyIubVK7Bs68PWIZvMM
	 KFjZnplgfhqi6gRqzCO+jA3v9UbHMd+CBgVgeHe4mivgTqHYsLpgD1liSoI7V1CX/wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662532;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4BlxWPRZ2PxXqOpG8Zfn70Tz6xuiVkcQnYF0JZcS+3E=;
	b=Sak3RkIEMTEwNAYfbFA4E1rNWbRsnv/xZiu84JJfC+0Jb/4b+HjQUn8N0Nt0R++xAkZi
	 D9dLBV/QXx7T3E6PIrRH+g6mMco+xClyae1VWQAZOdZ3Xg5mRfP9NmWrvq8+aLxv2iLDu
	 xQRLENZeuBUIIkWt7mhAX5ieN8UvVnxVUsH0zzzDSwsiwRZvXaZH7+49cHJoMZeUK5U4I
	 DuKPrmCElC8K0ZoSOUUe01ctQZvjOcGYITto/ZyWlBXVDU1p75MBNs0DOUenP2wBmloqC
	 LhOI6pd8hCAFlWg8Vd1M735ZGGbM5/rmXLN/nfo5bina35KhzLNPQSEhDdS0xYUfy/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X2ZssAjw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQHLkIhv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829CB606A31F
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 16:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 829CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X2ZssAjw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQHLkIhv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVL6s3865022
	for <linux-remoteproc@vger.kernel.org>; Mon, 7 Dec 2026 16:55:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=4BlxWPRZ2PxXqOpG8Zfn70Tz6xuiVkcQnYF
	0JZcS+3E=; b=X2ZssAjwXxzZihfYqh4BGaU2igQAPR+akfrmTdNI9pzabqLz4Wv
	cvByc0CxwXvUwavujH9L4HVSI/JJKFpGMd962iHusomRUszgGRXX4pm9QpsiOVYY
	Iucj94Z5CEDFfZR9Z+4d3LaqkIF1Ea5osTKCY3O61EK9vCZ7QQpb13y7heQ1d3wH
	nAVnj5UKTrLnU82qDcamC57maeH3Z+bzf7eo3vEJapmHSMO5HZEIdX7z3XvpAiH0
	fuUtlDC/53rK3kotoaeFad5iqTuGn3fEEDC5TDHUIjxSnaUxy3MUa0/BZOZ+Z1Sr
	w49uqYW/LjDXaRvUa8dKt+6bUKLhrikAAxw==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayhgjv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 16:55:30 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4b597558c4cso3592661b6e.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 08:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796662530; x=1797267330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4BlxWPRZ2PxXqOpG8Zfn70Tz6xuiVkcQnYF0JZcS+3E=;
        b=ZQHLkIhvvcAQypI53NKZ321q8JkJfWWVnJKyBdCS9sk5ES7HAMtkZ+ef/2zeDHGKo8
         CN2A+Y7ifonvRnCfY7bi0C6Jx2xVFrwV/Wdv6kdJ0dZAmPALLrERWufZULmUI+7k7BlO
         btxF26w7TIWUNZ14JMgpN6zHm4QHo+XW4EcyW/9SlEetp7U1lwX4TTc/3yWBNee2lxlk
         FEu1JSgzpZK+OrUaOuh/HFDpcHxUM2LAvbPNQRLIkz44JsXsMHutqOXoku66hv2CHo75
         iLIl3HOcHDbbxIi+dXSdu40mOLSWNTb/OhNPZ55ztXPocw61TwjjVn2BVnaFMiJByDGm
         s/Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662530; x=1797267330;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4BlxWPRZ2PxXqOpG8Zfn70Tz6xuiVkcQnYF0JZcS+3E=;
        b=Xeus8JhIVL3oksJVk7wHl5v5/z5AlXyQiAPNbdJ7D9uXjZqM9xbqxdeeGWEMEFx4AT
         WuxkyaJT8NVYa14ETUBELcFcCo1H5N7Jj2w+VdCA0JcPSJim6bcdM/8j0+lv70xzjIl2
         OeWIvOJ6eTKSB/fBSRSKCvWrZ3nUfFe+TYzhQrGn48foVbLSO81y1N63Nt/MoqfkJfWl
         bKqxq3iKoG3yg1SjrUseYuCWKH6LArI7lcTL8S5Yhr+t+u+Aq6KA8Nz+X3N4yputmjNM
         VMxHntTewSM9P11ONOZ2ppByG8FCUgzTCMOHK22BJBqORqZq6Ge/ljpWiD7IF0k8VkCn
         1pZQ==
X-Forwarded-Encrypted: i=1; AL+hErFeCN5aW1/oT1bpwOV7GitbzaFoqqMBHzuc7PYvLl2ALQAUcZQk8CFLeKeFBfxZbZ/0+AwM5+dYlA56BfXqoHo+@vger.kernel.org
X-Gm-Message-State: APuU4Z9YoWLvfNRTUKk2jZhqEvFg70ltvyGZUSCsG/8frQlXufojorhH
	UDdsUh6yacinXRsy9DRUHgmRbNl1I3Gz3eJFrm37giCa0/tPwHGmwQLieEcsWQLISrCv2mjf4EW
	FGM2AHeu682Azu15DBj6PpjsNhy4Eg726OU7Sruro61bWpgp6svxhAdp3+cm50VbNhBp8h6ZB
X-Gm-Gg: AZFdTZdmxu8enmhDmnex+7iAdVCy8/OkhzUNvGyCMb+wYOBR6pT94GKgwkcHnuP8sC3
	h+Hl7kktVFUvN7cZr51e2sDSSoGbhI2MRo4Gha8QIqdmPOl5BGUi8EGg+VbLqyJ3r5heUb4gOCX
	ilTdPbrvGaVULR5iPUQGSsZG8pfs8pN0Ku155+NHB1KmZsdsPWagH+E+Bv9ujCtIwqpKHOlQfE0
	8vS3LlbDioA875r7OMlck87SiOcIhj3SG/pL5BNj3PiYPnXTjzQg6b8jkNRjbyF/nPqyR6i2c9T
	ImgdF9jPFYBsX5R6GW5bV5md6bv+23nNjOG/wB9rSVEu0OO9pZQdgp+HY2xqrU2tjihfbEILKyh
	bNXd6qJ3gz5MpGV2IuFmyAZ2xOMkUVGj/IxpbUjMpZFh2qjKFe/lsL3YH3etcGF8AZ6Dzi5wYM4
	BsraB0NCjWZDwluqmFxUDJN6TunqUVPkzgdxfo
X-Received: by 2002:a05:6808:f0b:b0:4cb:f21c:a794 with SMTP id 5614622812f47-57f20609424mr10394361b6e.28.1796662529643;
        Mon, 07 Dec 2026 08:55:29 -0800 (PST)
X-Received: by 2002:a05:6808:f0b:b0:4cb:f21c:a794 with SMTP id 5614622812f47-57f20609424mr10394328b6e.28.1796662529213;
        Mon, 07 Dec 2026 08:55:29 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6f714bsm8206868b6e.11.2026.12.07.08.55.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:55:28 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: quic_akdwived@quicinc.com, sibi.sankar@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] remoteproc: qcom_q6v5_mss: Don't disable a regulator that failed to enable
Date: Mon,  7 Dec 2026 08:55:24 -0800
Message-Id: <20261207165524.1918590-1-gopikrishna.garmidi@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfXx644gI1uitUr
 yunEezMeDg79D3hSx04RHmPBSFdWBr70tQ4wqFpcWmRsUe3tqnxSjJ8xugPVwpi6rIes7F801Xh
 jvylGjb9ux8vTkRmI7+JIGvA6DFxBY7eY++pW8ZrYyR54QLTehsQGv8LT8btgjgkcddZVXL4OIA
 LITstB2ZqbX41PCPbRdegGcflegUbqYkCsB5saNniTJhlrBIEEqoMI6pdEOprf7i7mmFBhyq00U
 G1BtUIMfOaENL3mJUIpRo/XhIDDzLTexYUvclZgZldOVZoCzRo2DW4k04+7UkW7t/G4XfY3kSWq
 IE+OhwUE97aZqU4/6fEAtdyMYmDQl5oLkBdwzJMYxip2TW8T8cx/3KP5DzLWpAjDuGectP/AUz8
 NpSwqvJxuKSERs4trCxAlsfetVeBmjvQofE0FbUEryGq8kSJNKlIvRGyrm6baMQAcC2QUP5iVgT
 c4X7zsw8T+ae4VHvvkA==
X-Proofpoint-GUID: yxQctNNVASBhH5VdvdXfClfA6T6Pcx_1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX9hhTSEPmf6ds
 3fnDMkcKYnQN3SytzTVznw4oCQlbVts8URsg+ALuAWsB49Hmv25xODhnnKU/+v0QGXYQj0xRM9M
 OPIEkbJY5nYS6R0Qwqs2QSF6qXaTbSU=
X-Proofpoint-ORIG-GUID: yxQctNNVASBhH5VdvdXfClfA6T6Pcx_1
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16e502 cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=_5xdx0ag6yqpGd1UeuoA:9 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070057

When q6v5_regulator_enable() fails at index i, the error path starts its
unwind at i and calls regulator_disable() on regs[i], which was never
enabled (the failure happened in set_voltage, set_load or enable
itself). This triggers an unbalanced disable warning and can drop a
reference that another consumer of the supply holds.

Start the unwind at the previous entry so only regulators that were
actually enabled are disabled.

Fixes: 19f902b53b47 ("remoteproc: qcom: Initialize and enable proxy and active regulators.")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_mss.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/remoteproc/qcom_q6v5_mss.c b/drivers/remoteproc/qcom_q6v5_mss.c
index f6cd6cb688c6..0bb9c26c0460 100644
--- a/drivers/remoteproc/qcom_q6v5_mss.c
+++ b/drivers/remoteproc/qcom_q6v5_mss.c
@@ -336,7 +336,8 @@ static int q6v5_regulator_enable(struct q6v5 *qproc,
 
 	return 0;
 err:
-	for (; i >= 0; i--) {
+	/* regs[i] was not enabled, only unwind the ones before it */
+	for (i--; i >= 0; i--) {
 		if (regs[i].uV > 0)
 			regulator_set_voltage(regs[i].reg, 0, INT_MAX);
 
-- 
2.34.1

