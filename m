Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436259;
	b=Lj8J76lOdDm1qWsORUz7HRLkGCQKpuxApIy6SDMywtshN2reYwATJJTrhpdS8klu4SgV
	 n1ioxy4hk4AFSE8wME4RuwPtOya2VwMADvWxGLPnBXlgBONlqE4698jIkP1i4LKvT0FKW
	 kZkiTXoEeVNcYjrKgTql5m00qpLmJEOyiFC6MP5hS5T4ZI8THSoFaypGKOAlY6NdxHp+4
	 0RmfHvC4bmZVYkReG1F6brE7G6qC4XH9QJkusFH4FDM97Wf6g5SOd8PTnRXpZXu48esWG
	 2XJyhdK7x79yD0+I0V/aiQXhsk43ZehYRm5PbfUfrpJutpc8eSN3zShBW6g711AIgxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WMZX2nxkrFx4KsWsYqcw7l3kHfj07zjZDtYL8PzS5hE=;
	b=Zu9QUCe5SrtT4k1/ciNxKtzsya7AlMgBEaor7/BvOmLn1C41nrOn/QYl2dgyXUWy1NMb
	 IF1R48grdJETEvc50UREWWMJeXyAczXTQX2Miw1HIcDcl059EuprPDU4m779BB+s4bFFg
	 oc6CIRHHPeCMuPgwqGYFe0nKmuATI8xAaPO44lxK+r7NiJplTOeUpU8QhqHZrS5gxEMqP
	 P69bHsJD1klTp3vvqza3Vl28OmROgq4oFqMAetbJLFT841GRNslDYuff+1Sv0JN8B9AV/
	 D4KFMgcaTm4tBo3r3RIxI8ItgwjVJH88EIR4BPo0RaLHzO+aptesNIKIg6LX3E9jbYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXdOma1K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fkvjiS/3";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9FF60A2614
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 15:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C9FF60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXdOma1K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fkvjiS/3
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFoqE92893398
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 15:50:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WMZX2nxkrFx4KsWsYqcw7l3kHfj07zjZDtYL8PzS5hE=; b=CXdOma1KJnLHfxuC
	paXroRTLU+ZL68qccG4xjT87nZshZlNPGuSdbpH/aWMy43GTzZF9/DluaxkBvSi/
	mrIP6HGSwpkfViiPTjukY03sZH+jIqgfJN2vFjfwIgAv2/Dc5WTKCRisOwyGzPrd
	/WqSmfvlBZnN932Ptqh7eshHw4bKWYKM6oeKoXQFV1N+WuE3FjqSPt6RP6ELpTpr
	vgIMT8u/9KFbGdviLX0Pxd62tWVtT+E2S072454kM4jUeBkiQVZsG8woWDIxk7PT
	V7X+kHzDge506vw4k1QtHxL4Aaj17xGFExtBog7/nUyxAb29rFjd3bbZcT1PezLS
	bE6uNQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9crbu0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 15:50:56 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f01662579cso152930e0c.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 07:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797436255; x=1798041055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMZX2nxkrFx4KsWsYqcw7l3kHfj07zjZDtYL8PzS5hE=;
        b=fkvjiS/3cXEXg7K8x95sX94pvn9IJjPzqIhKYvLljKPTZYfZaE6jVSOD4rP05cNNoN
         tJfL0Q6D8vJLvzllJpgDc6He3/TqlH0TFhMU+NojSfQBgobsT2lkP/zIM9WU4TSOgQFX
         488LNyqaI+QSQgCLzMWIi/j+fJ2ofuX5Q8uCcufE10kpAUUEHaUBWpVfe1/N/+SeMBhs
         2aQgDSIv2M4bQSWfjYEYHre1ttEF2JHqPuJJplOPXNBk2aIyqDaK2Mf0oLAeNumI2LSl
         2kT0HGgCxfHbbMljha/q8Rmjo37gfuvoDR67Dvp/y4Q8SRGDxLl4Tn/at6Jw2vuZCmZI
         qXzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436255; x=1798041055;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMZX2nxkrFx4KsWsYqcw7l3kHfj07zjZDtYL8PzS5hE=;
        b=R8yBTzP27nzCaimc4OdphLCBvFln1pWA4qSKOvaFRW8X9nMRputPdck8CmFSwJsaLb
         YhVPYGL5n2jjA+ZE3IMPWdMWd7i+8Euc0mgjXYz8km2ayilWrhkWD0OFBKeehh593ZIr
         vji33Bq4m2fzKxIdTPEwVuYCMWWY5XQFOgGBCzN8ANCRF6e+XOVEjAYYZpo2KrrKFN9j
         W8/OvMd2Ytg5jfd6HLeqjnUAoScateArEVYjT1c8CnpjY012+m4BezGBwfYGEu32REhl
         BhleD8lufK3LwKUC4XRoWBCQcoeU5D0lU1jXIyKXVNnKv/6kD3+ovJlsSaQyx4alHt3N
         7DOQ==
X-Forwarded-Encrypted: i=1; AL+hErGBGaN1GJex2kFgRISxiWZ6cmyomaa/UObo3KyQ+frAFdpZp8gsw2r5wD0iHs/EbjwcHYlgm9KaSEjbPIQ8HhDl@vger.kernel.org
X-Gm-Message-State: AB4q+uGHx/ix7f0oeVZGoa5G35tBxt3CvyAqInPEZgqEnh+3EKvZ8QrD
	n1u23+0o/YnHAt8sEhSnN1pA4DuS5fjjcb378xr4Hu00xfC329pfVI698QaHE8KVNWdM8rCT5VO
	LdbSfzTmoxJofZLG4+gb/oEFmcvckwV3Q/0qXiwFiHT/y8GoKjB4a6xvU+AAA4rDoRWQ7zcRL
X-Gm-Gg: AZFdTZcgUXxwNdmeHY4QH4ho5ZtYZJFalzEqMg8GRFqNIuRhzZqsZWCTpgq8Qlbl/gO
	2OaADIATtFDMkOaqLYXNHhNO2a7BNsSlW9g1n1ED3svY6j/hzzHqsnZQcw5CDCYY8TaB3XTQdWO
	TJdkUJi9yIYzaaI9rBJkLv1A9sp2FSTvytU1KGmcRoywhSgfssCAKqowxFNhPTUd7bH9vW3HIXw
	O/6C6oSZUcNnR32lNKkp0ystZsL+i2G01v0Mvf2dsD4lWAb5ocZBOJ6IB3jjQMKmqF7q7EpKH/E
	80ZB56JxrJR1f9I6JgXGgUfRNeEEQPHgxbRYTchKPBku9mpga4ESh6U3cBfJVYrHfJsMLve7wN+
	hMaN5Y1HLfDr6X5WqMfbWd/o9Uf3TSVM6dq6FYZTvjYUgOjqprN69MVG0hQwjkfqlAI3V+dMVBr
	c945PJZQ==
X-Received: by 2002:ac5:cdb2:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f1ab6c0712mr1702656e0c.5.1797436255154;
        Wed, 16 Dec 2026 07:50:55 -0800 (PST)
X-Received: by 2002:ac5:cdb2:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f1ab6c0712mr1702620e0c.5.1797436254585;
        Wed, 16 Dec 2026 07:50:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm92471266b.9.2026.12.16.07.50.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:50:53 -0800 (PST)
Message-ID: <95b99275-e63f-4bcc-9e40-c8680caf16f5@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:50:50 +0100
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 2/2] remoteproc: qcom: pas: Unbind the remote
 processors across hibernation
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, Birk Skyum <birk.skyum@pm.me>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
 <20261207-b4-remoteproc-qcom-pas-hibernation-v1-2-86f0c1345aeb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-2-86f0c1345aeb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22b361 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=-6JnGd8Gj8usJDHp5KEA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfXwTxOcQbqvtVr
 YhgwCZHLaUOZ4QYCu1nmsx9nUdamyGeY58w2ZTc47jOg+ayY+sLQbS/62fw1ChnPMOAqLfgclIP
 EJf6mCkmTqyUXMpNG52dfo/db3Xq+/I=
X-Proofpoint-ORIG-GUID: MQMqj04JYa2hN_aD1ToKrvf0jfDOAB9t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX/ZVrU+LxoTfh
 ofwO/jGRwemQv/0zGpu6pWLjNhcefIWIv5enMbsaK3zc0TmvrQ+17ibMIB6vbqT7dxHnmJX+3r3
 WXpOEThfPrEjxByr0Xi/B9dvlgRrWFWh3EQgafWweouKFHYxWv89yZUJPa4Z1C3EL7zqPqNwLE3
 zOEfC+6bf+c0uJVIv1OiIPdwNqOWeOrRPFA++Tf3zGSe3VnsCxoRSoyGj+vULSgC2HNzcxylpFh
 zouAXs1V0TRFPSIakjJGrwqoOoaQcMoK7tVb1cFF/9iZWbVSob+o8LH0OZGd3uPMfO7fLNLj5Ty
 efASpOhHRPOmPSH0pSaIRYUyAxkqmWIDE9oRVgrz68HB/x3zRJYAJ89AV+l0mXpo39KDYhnG6ux
 Uc71GTFlMQpMDdpdS4eE3uAfOc6yH5m39WRJRR4Yx0UfnOpTlFmLn78Ep6HSqvTAp5Pn+jnw/TG
 2/3UzmmQJ3IDj8rm+7Q==
X-Proofpoint-GUID: MQMqj04JYa2hN_aD1ToKrvf0jfDOAB9t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160063

On 12/7/26 5:17 PM, Abel Vesa wrote:
> A hibernation image is restored after a power cycle, by a kernel that
> may have started or attached to the remote processors itself. Neither
> the processors nor the shared memory, smp2p and GLINK state they use
> match what the image remembers, so the restored kernel cannot talk to
> them, and cannot stop them either:
> 
>   qcom_q6v5_pas d00000.remoteproc: fatal error received: xport_smem.c:709:Assertion 0 failed
> 
> Make sure a hibernation image holds no session with a remote processor.
> Before the image is created, and before the kernel that loads an image
> jumps into it, unbind the remote processors. The ones we attached to
> are detached from by the remove callback rather than stopped, once the
> devices depending on them are unbound, so that they keep running. Once
> the restored kernel runs again, or if the hibernation or restore fails,
> bind them again.
> 
> If a remote processor cannot be detached from, or the devices to bind
> again cannot be remembered, give up on the hibernation. A remote
> processor that probes while the others are unbound is not bound, it is
> probed again once the hibernation is over.
> 
> Unbinding rather than just stopping them matters for the devices that
> depend on what a remote processor provides. fw_devlink makes the
> remote processor the supplier of the consumers of nodes below it, like
> the LPASS macros using the clocks of the ADSP, as those nodes only get
> devices once the remote processor runs. Stopping the ADSP alone takes
> those clocks away from under the macros and resets the machine, while
> unbinding it unbinds the macros first and probes them again once it is
> bound again.
> 
> The kernel that loads the image must not have attached to a remote
> processor that it cannot restart, as that processor will not accept a
> new GLINK session afterwards. For the same reason, a hibernation that
> is given up on after the remote processors were unbound leaves such a
> processor unusable until the next boot.
> 
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

The idea seems good, but as Sashiko points out this implementation
is a bit wobbly.. 

I'm wondering if we could """"simply"""" use PM ops here?

Konrad
