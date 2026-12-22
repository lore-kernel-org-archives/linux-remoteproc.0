Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932302;
	b=uRdqY4+V5bQCpaokTHUkwtKNOOT6SJQhlqC3+ODLzntPOaRY8ymkZmEtvHD4GC85dLDS
	 1FwmAEJ4Dv9I8SEz1G5bpltNvB4pSoeoI16oIXqsELOOca6tWpkX/kU2T6wXs2AmCqFv0
	 ie4i90apaLW6Gq4FRnqsKsjNI/l3zNpz/fZSUTW7DwiKBe8PAais8h+u+CoRxg1b1pxfz
	 lbLWVfoVa+bJj3almFcDZKDeKadR3lBUgsMb0HKcoewG3tmDTEAWom4qEL7p5hTX1H6cI
	 /MXAOOy0fvOrzZrOTNmmCGNxcUdz10dZ0C9srH3jRvffURAIElQCcYPimOJ9Shkdvqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fsjd7v4xphPzXJvEq5awB7M8WsCBREPs4Rew3rfm6gk=;
	b=S2Qb9LhUxidByObUEEQgbiGmKLhBxUmwX6Qh9qfB5EA2qH4mIa+i55m/Pp0tACAFp/YD
	 vggJ98VpW6pAR5h++IRqlUCUHQBwwYpHYIlXylEoXqINJS+CnIQoplUwYXoKyMgF2Uqz4
	 5x31M10+U6dZhpZXAdxhlgP1QaGgRpccxeqY83pCJBaMP9bnvGt7mP1xfunqRyIhdbUJv
	 HURREHGRcM2bvvsVD/IUfY9iqXgwOZ/Exll1UKtOlqYt43p+4zBtywHnwlL0jmzjZTJHE
	 qPCM12z9hDzQsxMMp2RJIA+6uOmdqPt+Vl9M07LhSiFHb3GTHkR1zKcmDvvlpNdIPqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hkf7eZKw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QLwm7IZ0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66482606A33B
	for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 09:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66482606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hkf7eZKw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QLwm7IZ0
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BFd62023124
	for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 09:38:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fsjd7v4xphPzXJvEq5awB7M8WsCBREPs4Rew3rfm6gk=; b=Hkf7eZKw4JtRK/th
	eAYIkOBVwtim1OcjycA5rCxP+owd7w2bRWt3x3FNdbgmYUobDd1718b9nem7lsxL
	AW0lCHzBAsAKb8Ua0FuTjH7jluMnzB9erL7MNrmOLZU2hqa75zu7bh9k7QB/T0cH
	YQJN6ChehntSKHP9GJ8A6r41manKr9C+KgaIiOWKyeRH2B8YKYGGR6mFNB6L3OEl
	AfRYXNQHnyMsYCkObsVbSCSC1K3hpqR86lVFTpmbAEVXibpLQzdgUwA3NmnBtRr3
	ZZI2OTEw5nzYo6ApIbblOxFrY11RgHPU7Qkd/KjaIYE2VaIyvYD2W67rklMsmw4s
	nhlGMg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvat6c0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 09:38:21 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f32050e72so77401685a.1
        for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 01:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797932301; x=1798537101; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fsjd7v4xphPzXJvEq5awB7M8WsCBREPs4Rew3rfm6gk=;
        b=QLwm7IZ0ahLrl9pqI62eAjEiLdXcI8qtiGvRYI8zkcqB44SQNTVBioJIAySCzRUyNt
         KvBcxqdWfpcWQpyIYiDbfn6uy0diyeLnSQkebzuuIUPkmqcw3WElieXZqmNV5aPIIH09
         byt9DksS9EOboZJnQdu0DrP5RPjjFNHtDh9qdcHz5yxqhdIrOuO0OsSd0WEyE9EuuDyg
         N4LLlQgmqZiaq6geYtFd/siFOmgICfBqn4UG378565JhQhHQ1SqBCkbU48mU+vJTYxUv
         9fRDDNCGXbi/NjqmE/JuN7zE7+gsPQPol4DjjjqFG9/8k7UIMPD+YJ6Y1HiL34f503W6
         Wzlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932301; x=1798537101;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fsjd7v4xphPzXJvEq5awB7M8WsCBREPs4Rew3rfm6gk=;
        b=VjeBjhBXPIgiAhK+O87hIvDV/FVg/lhoYSZcAxYvlhyujW9o3nzNAf5It4iBnXmnKF
         KxkTF4MG//TUOEZINvDTPO/yBaw7407eNj8pi8qup7QPeouAIO0dU4TPDjkx0FdUtvdN
         86Aro/fjQR0yaQWoZK9SmaK4nuLqaLWYF1lRqqRcUdzg29zRErpthHWn28baXA8xQ2ht
         XJfaMfRdxvl0hKlvj1BBbwOVIk49YNmBnCXyOU2VKd2WsbQgmV29B9IeBhD/KupfH4ro
         FlOK8Gri9Qdzf9ZL25hBG9/XKCjyuR55ec71XY9+/mz7hBuSJZcUuWCUBYFekupWx82Y
         dJLg==
X-Forwarded-Encrypted: i=1; AL+hErG8yhhBr94AzPIDrRQy99Oirh1duKadJ4QnPpedmTSB1rn3N5YPhqaRZN2/2akxqYoWHA6RHdIXiB9AhSB7+a55@vger.kernel.org
X-Gm-Message-State: AB4q+uHvgnpXOYjEpkh9chM+6kiLv27w5DoxDk/RZ70QYIQXrELwGgzZ
	ZgVCFY+z3UM7MqNsHhH09lLMgkbZQu668fwXhHmnDgkvxh+LRLuqR0E/XjFkZ1VXdtmVNZQGEi5
	tRRk6dM4JgfLXKaXOVT0/UIWZlzS1eVhjdov6Zq8bbA3LTJCZnYHxDoIf3a/vt3LkQmhXLdtX
X-Gm-Gg: AZFdTZdjCZYByNTAE+jnLXehTKXlkK1VhiBD6mbCmfdzoBKlFFhLBQUM7Ry5K9CatS6
	AVBUgcUfOs2SGyO/eywd7dLAGJYCrZ1E3lt4pD8XzWX8Wb2++fZKeFjhsprr9sgVJFUck2y7Wlh
	r84X5jmwCC+EqcZCgUXSM0pRTXE7SsCB1JYTKQbkH7I7YXaq128Wc141OHqPEHZ3+kxcVskcBP5
	xv/sFWgAvEuiaYY/i++BhO4yP7tmKTJXjIIV1i0CCtdFXN2fhTI30oDQFVuJBKxH+l+v8mK9vNS
	YptMK6jnP26mntITxoZCGjh9ClUvtKhSP5XeP6fpRJqsb2TPzO4qJD+wLCjnvy7c+RPeovQISzf
	dW3nUu2jca2ObEd0tPsZzoBkIGSx4zfZbzWYhXmt1uXqXnhXsi7m/iGOscJB6C633BWxE0YOVeX
	2le7FGcqSnmaR6OMhRSxF+Iod86XoUyCz6E5uZonat3DVa0Y1r8156zvnGXNCm4mHzi80ZM1LMw
	Y75JIG1/1IgTA==
X-Received: by 2002:a05:620a:2a12:b0:951:452b:9282 with SMTP id af79cd13be357-9562b5548bdmr224299485a.20.1797932300717;
        Tue, 22 Dec 2026 01:38:20 -0800 (PST)
X-Received: by 2002:a05:620a:2a12:b0:951:452b:9282 with SMTP id af79cd13be357-9562b5548bdmr224294785a.20.1797932300233;
        Tue, 22 Dec 2026 01:38:20 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm18183548f8f.0.2026.12.22.01.38.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:38:19 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:38:16 +0100
Subject: [PATCH 1/3] rpmsg: qcom_smd: Abort blocked senders on edge removal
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
Message-Id: <20261222-wwan-fix-remove-abba-v1-1-b46ee0968956@oss.qualcomm.com>
References: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
In-Reply-To: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a450d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=y-jd3142LnJReRIkJPcA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfX8YnNVkUP9Pk6
 8HcVRwOFbwqjsHzCefZOD5lg/ZPVcjV091DwybtmFnitfxxWHvMksDl/CUJpN20IZ8g5miRxjzx
 BT/0VK+Km/YHsgbABQcOOEAqfB16HHma5VDJEpDp7pOH1Ash3aV8k7T1NAXMltlCHFVqMcf1o+I
 e7E8z8KmWRSnUGewNVLBM4iFI2WWaP6/rSlATHKGAQA/gda70FUPYNRPuIg8Y1sp+CJB2uwoc7M
 OliGNH4laneoMXo7K/qaESNaWd6kG6gqRaiSsb7uCWY6+G3eQ8cyms5NTIiIUbD83k43gtuy0l6
 GAscoCwPhoIeHlzJexXT54Mf5/+N4Eg8cUTjg3IWVPpRt1p5Rs9AdE+smJnMJuZjn0tcW/zg+gY
 v1rC3ezKcQKpsUH9S/1PFHWac/n25zdKKpAVS8h91TsHHtvC/FHI5IcUSQotnTm4bZbrDGvqneh
 i2d29uOsogvu2n8b8uQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfXzxV0IVmNz9jL
 psajhOC0uD9BBs+tjSs+PKIoIAtyjRK6GhDWtRnaEB6IRcS0gUtdGrpXBy8XLdSaeLnABBYJPkk
 Q90c72Vcuw8iFGvhCllbhrEJkse8bJA=
X-Proofpoint-GUID: qDSlkfimIZKLOFm_HzNoWxqpLpck-Mnv
X-Proofpoint-ORIG-GUID: qDSlkfimIZKLOFm_HzNoWxqpLpck-Mnv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220022

qcom_smd_unregister_edge() disables the edge interrupt before removing
the rpmsg devices. A sender blocked in __qcom_smd_send(), waiting for tx
fifo space, relies on that interrupt to be woken up, and so may wait
forever, e.g. if the remote processor crashed with the fifo full.

Clients serializing send and endpoint destruction with a mutex, such as
the wwan core port ops_lock, then deadlock on removal: the sender holds
the lock while waiting for tx space, and the client's remove callback
waits for that lock before it can destroy the endpoint.

Close the channels and wake up any waiting sender before removing the
devices, so that pending and further sends fail with -EPIPE. This also
notifies the remote side, as on a regular channel close.

Fixes: 53e2822e56c7 ("rpmsg: Introduce Qualcomm SMD backend")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-cc872231-49bc-4885-b7bd-483aced6e1f7
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/rpmsg/qcom_smd.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
index 7dbe1c6efe41..c6f104cf3f5f 100644
--- a/drivers/rpmsg/qcom_smd.c
+++ b/drivers/rpmsg/qcom_smd.c
@@ -1540,12 +1540,26 @@ static int qcom_smd_remove_device(struct device *dev, void *data)
  */
 void qcom_smd_unregister_edge(struct qcom_smd_edge *edge)
 {
+	struct qcom_smd_channel *channel;
+	unsigned long flags;
 	int ret;
 
 	disable_irq(edge->irq);
 	cancel_work_sync(&edge->scan_work);
 	cancel_work_sync(&edge->state_work);
 
+	/*
+	 * With the interrupt disabled, senders waiting for tx space will never
+	 * be woken up. Close the channels and wake them up, so that they bail
+	 * out instead of blocking the removal of their rpmsg device.
+	 */
+	list_for_each_entry(channel, &edge->channels, list) {
+		spin_lock_irqsave(&channel->tx_lock, flags);
+		qcom_smd_channel_set_state(channel, SMD_CHANNEL_CLOSED);
+		spin_unlock_irqrestore(&channel->tx_lock, flags);
+		wake_up_interruptible_all(&channel->fblockread_event);
+	}
+
 	ret = device_for_each_child(&edge->dev, NULL, qcom_smd_remove_device);
 	if (ret)
 		dev_warn(&edge->dev, "can't remove smd device: %d\n", ret);

-- 
2.53.0

