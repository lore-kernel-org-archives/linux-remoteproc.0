Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947539;
	b=gdGUoj4kmHimcQci9luslbe9hhYhwrYnNA5FPknBnAvlHWNsktWvHxUPlN3dUjGAapV6
	 sMggkEIx9mhsL8IGVcm/NhPVVojKDXDZPWGqjnZ7IlAtY9HdJayyvA2e1dDjzGWDBqLC5
	 j3V1E7dOZUGp5CFl7q5j5Hd4q3EWegX9rS197DGDUCr42PsUwTLaq/Y5+6OG/K3ATLU2O
	 k4TaERF36lHZGelh06fJYcp3rx9Xqw47AwpA+58piexg4OI90o6i+MjB7FDJd0b8ZgrmF
	 YXoLDocP1F/o2QQ5DUEOdhDrbM0R8PFDD5waN8hvykomQ7zz6tq9sgRwAaR0fnUmB+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947539;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
	b=eosSXfTeUJ95dX1Nc1ZbGAAOVGETtb5jtHcieiFeMzr6xUr3J3rhqZcd3Son+77Ud59Y
	 YdeDIaZCYNJ8uygMlGkQ/LBP3CGndq4dM0rTfxMAyBnjrHtbFOG0p/959bU5QFJ4RgqWf
	 M1KdqLk9RymmKk2ssrPVO7yFSuWh3fBKit3dSlL8E+2j71Y4omQ6kV8I6hRBGvxjerjpf
	 m/u+6qKosb4zmxQuzG42Lh/VaHZPZ9NukXJVURnvQU3+Vrv9N/32eRwXfBU4dGwLUGDBR
	 MqkgkkylBngJJawlilnN2ZplG8bs633sqlaCgjNN1uejHSI0ko/35ppnTl7PLtocm6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOeDjarM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDPn4PBd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE58B606A338
	for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 13:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE58B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOeDjarM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDPn4PBd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXJP2600398
	for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 13:52:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=; b=SOeDjarMA1aes/s2
	/MvTjHFHU4raDgWpSpXCNxWor8U1SJTHr/Hy569Y4zkjqtodjJLioD9NLcT8GHR6
	w7VHIdm7XijTv+7Xj12jaMTUNa5RlG60AvtHqimexMAKmY7sOm83XfhbBMO2K3Nc
	OTiNbbVVwcWQz9wxkj6oKp8ElNyCgJfrPOYrfSbp0Sy18W53Q8ikPW7d7xc4fRWq
	DWg/3bR02oZCJcZ1mX1uotptm9JvGvayQ2t9NCHAuvQqdD1Y2PdCokx/iUrl/F2+
	O+yTlmB150ozjj0tXM3gkbwHcpyWmoV/V0P969ZFdrHXjTLYuYF43rRT1bq/lQe6
	daAhvQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0drg63-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 13:52:17 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37beso184658785a.1
        for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 05:52:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947537; cv=none;
        d=google.com; s=arc-20260327;
        b=NR5Ar9kSq+YnQsCtlSM7S92JcM+2SXdw13/NO9cH851G20QkeD5dG4u5gwBOcdN6kE
         9m+ITBRvB9OF2Xo3dF3vNGdnEKm4sabgFjCOhJ8YX1vVima4/VVDT5skUwnwTGPHk+nc
         hdP/EFNq6wbRsylnkiOGN947fbb+IznaK6bcXPwWFkQuI/BACds5g9yHz71+MBJefL6T
         HJMQiCCxMUsBTVUUvFuSvk9CIrg7k8lY2fZJNx+Nc+EPZUA3eFTXAzWTxspWgdUqwVzT
         yCj8lD41tD+++pu3DTng2P7KmsFdWwoJyQbJ8ps5s7yNqbN0YIvif87RfgCp0JpEYE5f
         0mqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
        fh=dDQE4Q0VePHJV5t3P4jf1XLuRgFSA+UrQs5mSOK7pVs=;
        b=oqL7vU+XitvzxQ9NSb41DOJ9DmC9bXVA7d+a2z82w9TLqvQauSohCrwjGtWnSmRYYZ
         WLu9WIJP3+KlVOcNp7kLFumTbt7Qgl2IHLVQVEzUSW3OtpKRN4gZP5XR9BYTES4zFRtN
         cnYUkyTrd/u2sn6eKdZNW7In/xwrA7b6Go86rrhYP7WqvO7sz4Qrtyw4U27Gw6EnPmH4
         KLhyrADFJr5OGJft3bPM5tWcZSh9rCD1V0Cum4iNnbidxv2mvUJ/1O7S7dRaQlBfAxAA
         D+r49FKiTo9FAqm6K7R9Kcd1O+51Ku6h92wa+kwYJu6YP3Df4OhdLOr9PSnoUM1NmsMG
         yMNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797947537; x=1798552337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
        b=PDPn4PBdX9Zw8p8F7mqZ05fUrHvJyYc1y+Pc+fWrd3evK9o1Xpwu8Rukp4lkyANEee
         wJgqfQQ2yfsTJXFUMWkd5GlCqLPQEUos/XHrtPJNtDCrvYxMdcjef+QeQINX0cZg2zj7
         ETFBvEGz1zw4SceaJoj1GD/EJzgRsA1I+E2zQW/ILDpJgL3xIRTOAPi/WLmgoGoQ7Efx
         fcrauwRUxURC6qRU5JJhw//zVBX+CSdbnNtbGGGQ15ZlWeuCu+a7ganRfy78ByIjybVs
         5edROTNs0fkz1e8tnHJPrf+WwZWDC/2Sa9dyXa9K0BvD/K9xIHg1kAY2K/Ovxu3e7EMu
         MJXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947537; x=1798552337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
        b=skspK9jiE2nBShjOQ4P5djTgJml0Vfa1ikZPYwkWyY0USDyUDO67Y0r62zvHZJrhEG
         wJp52MVn4E4ymCTjVzRv3oZXybDm7hofvpRz36at2Y7ZoOpBecrhbSFnYu50zCWAHx1J
         c8KNEFrBSt+3ce9gYw22TlzdgqQJoxYhddiqmcHzDq7VIm1mSbnWGLpc7uABDysx3LvS
         AnDhSG2OdLpD8Sci2sfmKpaWs/NRWh0sTpa60lTIpCjs8GQZNxABB58yZqCpG86K2Jzi
         SGRaaWtgI0MsnJNXhNwlb9/9AeVPkh/VjhjQBIWHM6F50qQtcwuRH6X8jqCWk02jhzx0
         Hr/A==
X-Gm-Message-State: AB4q+uGhTSulB3/jXB4l0fmJMD/uQ+l98baJXV/5hTT0PU2a48z34f9Z
	XT7wI214y446vePrLbzDuovAPeRwEwlgQUMW2SQfXoopRO8a5i8CBMrn07N97UKjvFwW7vWxI9c
	hFys2UssB9qn5A0+zwLnlBdAwQY+20wKVMl3lUXhfLg08z/0E7edPNrvVRx36J3QCO+NgHwPLF2
	BeekhmpQBAmdsizlA6fR/RCxLT26ytwvVzSRxdYgWatrTajKQ=
X-Gm-Gg: AZFdTZfffl1ma6bSP/eKHEGJDATo05O8j9eckFI5NHT+iGPY2N3PEYYgmwSRFlDUpJ2
	sSQXaO/M9SDbEyrJjx1S+0Mt6n1lM1AEFlrr6r0lgqS/kr/yGGXcx3Qas2nBFrf/9Ya5iAJ1nO1
	xPfPlawyL/e/k5o6YNQoMFDtuiAprN77AGO4nikoAtpaTDJLEr2foypN0PQoOEX4v7l+UvJAsBR
	qJVz5d8RmucDvcXPn21AJhX9hlUp7y9qbouPiK21GtVVuDv8bgXDaQErJLZ1vQVuiJcHfQngvYz
	YpZQ8J1ZHgZEXFcIwJ3db8QLV+wyzEAMxQrv3NY=
X-Received: by 2002:a05:620a:4512:b0:954:e28a:f9e3 with SMTP id af79cd13be357-9562d1841afmr335436685a.67.1797947536892;
        Tue, 22 Dec 2026 05:52:16 -0800 (PST)
X-Received: by 2002:a05:620a:4512:b0:954:e28a:f9e3 with SMTP id
 af79cd13be357-9562d1841afmr335430485a.67.1797947536338; Tue, 22 Dec 2026
 05:52:16 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-wwan-fix-remove-abba-v1-1-b46ee0968956@oss.qualcomm.com> <50540063-43a0-4bef-bb99-b65692f115a7@web.de>
In-Reply-To: <50540063-43a0-4bef-bb99-b65692f115a7@web.de>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:52:05 +0100
X-Gm-Features: Aa3M54oSrwPTot4OwfqVjltmLe2leM7HWlF8Y7a8nW9nX4yzSJ2fjgIFAmP5_IY
Message-ID: <CAFEp6-0jwp7QddULxH6_8SnuV5uM8kCpgP6LuRhR--5tWNkDBQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] rpmsg: qcom_smd: Abort blocked senders on edge removal
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        netdev@vger.kernel.org, dmaengine@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Andy Gross <agross@codeaurora.org>,
        Bjorn Andersson <andersson@kernel.org>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Jakub Kicinski <kuba@kernel.org>,
        Johannes Berg <johannes@sipsolutions.net>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Stephan Gerhold <stephan@gerhold.net>, Vinod Koul <vkoul@kernel.org>,
        LKML <linux-kernel@vger.kernel.org>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: aXaMAYHfR3WXiZ9oNnafeCBh7crHkX-9
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2a8091 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=P-IC7800AAAA:8 a=625-r0rHC-xZLXZePDEA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: aXaMAYHfR3WXiZ9oNnafeCBh7crHkX-9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzOSBTYWx0ZWRfX/XM3IEe2UTWI
 sS709H8J6qFzlBo0Pfw9+96om8EG3dyRkhWzMJgsdVFN4AFr/X4lVwHQuY/+17flna21bLLH8Xa
 vNR+LaR6zs0hs1BMgCHXKTm4dGpg4Bo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzOSBTYWx0ZWRfX+AzN4T/Hna9Y
 /LU2pGjsgPuhJafD9QmMpY52i3niMUUil2WbntwrYbzawT0Xj9Fo97FKd8CmCjzOktRz0UrT7cE
 iC2xjZwdoC2vT0iXrF08PTtGyXcqv8Yd6TwZOhIGsH0dWrRnnwsccq8McUcUCL0e9aVKmpaESix
 3+5Qa97wcK8SdrTuJkQG8Dd013GXHeR2+O4arQAT4RjI141sSd1oP3skQnaJ2UI73srHuZ7VGPU
 +feZTGoHK0ts9LKXoP/w1KYxUX/Zq2HROARveXfHYJ7nvBhDulnFDDg9enLuABTZxR2hcRyvbcO
 eScBYReV73bL3itnb9gS4jyJrIy9Wf3z4w8S1nZLyaqldgbLGKy9dbcoTsardINhtZDdxJkkHIS
 uC0NZXGPaw0z0HrZpW3FSqrSyrkCCgvL/wTEy1O0x1zrMjvdFID4ptPTgoo6VTmOVpq38g2yWGF
 LSGIDwEMe5if4T7DNww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220039

Hi Markus,

On Tue, Dec 22, 2026 at 2:24=E2=80=AFPM Markus Elfring <Markus.Elfring@web.=
de> wrote:
>
> =E2=80=A6
> > +++ b/drivers/rpmsg/qcom_smd.c
> > @@ -1540,12 +1540,26 @@ static int qcom_smd_remove_device(struct device=
 *dev, void *data)
> >   */
> >  void qcom_smd_unregister_edge(struct qcom_smd_edge *edge)
> >  {
> =E2=80=A6
> > +     list_for_each_entry(channel, &edge->channels, list) {
> > +             spin_lock_irqsave(&channel->tx_lock, flags);
> > +             qcom_smd_channel_set_state(channel, SMD_CHANNEL_CLOSED);
> > +             spin_unlock_irqrestore(&channel->tx_lock, flags);
> > +             wake_up_interruptible_all(&channel->fblockread_event);
> > +     }
> =E2=80=A6
>
> Under which circumstances would you become interested to apply a macro ca=
ll
> like =E2=80=9Cscoped_guard(spinlock_irqsave, &channel->tx_lock)=E2=80=9D?
> https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/spinlock.h=
#L642-L645

I would generally consider using RAII when the driver already follows
that approach, to avoid mixing different resource-management styles,
or when it significantly simplifies the code, for example, by avoiding
error-handling paths and goto statements.
Also, I would avoid introducing RAII in a fix (intended for
backporting), especially when the original code predates the
availability of RAII helpers.

Regards,
Loic
