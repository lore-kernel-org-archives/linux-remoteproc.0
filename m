Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636881;
	b=x31rmtDYnSX8qRp+FUZXDhqshrgGCaTuLePzQ4mVIYEOTioWeOecVScfQ0B/KZaEUNPv
	 PvXiCaeOzleMysZE/VGAKsqDi3mdheac2Oi4pRx52GnOhij3h8FuvrDimmYibc3XY5Mmg
	 dJfuZjreyg/PjvyJ9D2ncUiPhRtax2o85WQ2/ITR+FBrksfexo1iplqKWJVdPYroHcZ2X
	 UIKqusTS9Tzg6kguwMlxcaAWIGNu03yZMYOMgv/yXhyfCpAQnipXdKmwBiEZ3nn0oDl+0
	 fxoQoLyJ6KVPuJII/NOyWS1We4cqC5UB2HK24jvHr/80CwJ++c4+esUQB/+sZ6ZdROw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636881;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iFqzPnTckvCzFN/6FyPXHwGHVPYWDuX5jjl7c/yTriY=;
	b=X+2arWse1lHGYjc7Ems2byGZcwtK96V5CzJSzagTbzSz2OXfi2kwPBXQBHiDNZThjwwQ
	 +54qLBJo0h/jS9LbqEa6xuNogksrky1pnyyhIEeZcrJZphq1QKszXqCW8pZf74uf1oPa8
	 S4EY0TebC1bhPSkAWzbGHgPYFMCefA/I0xCa8ru45pqAoyN5LkXTO68wkFbBEReDI/yeV
	 ifitEXMuA7vuKj/BblL9RpC1EPv6DWfcTiJZWQkMh8NdlwmxyA++IBUiL97e5L+Sskv0o
	 JmIwOe9i16hvW11uGhMRb1MRdf0cshGEW//ZbKqOe5ROWCiadI70edYGB2B0TLwuNnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="m5Z2wuB/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3ifWONT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92AC3606A322
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 09:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92AC3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5Z2wuB/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3ifWONT
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k3cR2543526
	for <linux-remoteproc@vger.kernel.org>; Mon, 7 Dec 2026 09:47:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iFqzPnTckvCzFN/6FyPXHwGHVPYWDuX5jjl7c/yTriY=; b=m5Z2wuB/PDmXYKPZ
	7wehl2K7ROT6gSkdCAXiFuuaiXVnw700jIagoxdl2IgwMx+sWKyhT8TNHJxRnrPj
	48NbBczORPTIXfmatqmkSK7uxLMka+ojBPozy4qpX7DM22e5ToJEEC8ZzXX7uhmU
	hb1qa65C0SQcKp1eLQyQoMHkm1+SQ9kc4M2ha8+rkBlO70w4mNJW7Hv/bf2L0SNB
	5joFhsngtIvpwkeCXMe8EQkxIAxb2DgmDzU/SDDM5ZOv5R1aKe7rUvG7/v2Gzh9E
	ps0SxiOShdX/1jLUjBTcvp20+o+wAYXU4rIvRYFfrkdIKBVARMZtJQcEDi6MahR3
	oFbmJg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtpxbh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 09:47:59 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f1f1f2ecfso67456685a.3
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 01:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636879; x=1797241679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFqzPnTckvCzFN/6FyPXHwGHVPYWDuX5jjl7c/yTriY=;
        b=T3ifWONT+VXHepFvQ8Jr5wBUw5BygIHnBbRJJspbuqn689nwmGyOmnNdXsKVblDFIy
         MNi//OT8t2lk/x8rvtN6XZEP3LdiNDUhYH8HAgjBZ+j4bxCPK3xU1QhAl4NgUi8wzqz2
         IfuSOeRoVMX4DEfX5nwzIr/BUa8PVnWOrZMQ+pKO8QQNDDNI4YbWvtvegsXN3+Py2+qo
         IEvl6iM5esaj8eHCbdFJQrKzg+iOboPZ8c5JxxWXgEF5i6rjvKz4dBMieY4YotC80pqn
         9Wv9cBkj7/uthWYi57C1VP5S54UFS5sxNfWsF4nF0jo27gGFYS30WYhFB5Z6kFZF8Vr+
         +hdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636879; x=1797241679;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFqzPnTckvCzFN/6FyPXHwGHVPYWDuX5jjl7c/yTriY=;
        b=LtvP3vEmJIjfYAzluiHPkj3cPdgsVDIZwXzzjz7i1PQBpvdPQpNYLuhEfDA8Fipioy
         QuzoU9YURMpuoVtybbY3G/E8vQjHQcAGYF8vuECvsVHInzqd7NerxPDIjTZOs+c2Q6hn
         RiQRHUokJ7XuFPhZWjRzLRaA/2dR4PhQJqxa1FPdDBql75eaBZkzlMDao/pVYWp7rXCw
         asH3m4T2g2ZwrTUnGl1FZ+vu/77bKm5TgRQLpcM70X+zNBiYYuzaUQfExrB6PUk7N6zm
         sPsky5gmz/SFVYZ7n6aaJqk95nP5poUUoG89IH2JYz1OiZxpKofZgL2g2de4c+TAKZ5J
         At6A==
X-Forwarded-Encrypted: i=1; AL+hErGHdrob+slKeHzAT2AN38t8VkiiJdkHE5TAQoyAOlSyYrW4PAGV/C4CsZaulAmGPgn2YKN467JKwkpszRJ286QA@vger.kernel.org
X-Gm-Message-State: APuU4Z+mDyv3R3kf2oCG8D6zRygVNEqqw3O2k2PSMsX2+wznd8lLAqvJ
	gvFaqDdLx3+jesTJVg/d/IBUThuWgHvYp17nXiYQ/IOi8Li9MLhVLmtPh3rYljK151cd2GnUXgl
	jIKlePu4sYM/Sw5ohH+vU2DmFKhPuOgUX31F7JPXsrz+ioXpJWEUbDFJaFN4bBYDL/nXolzUS
X-Gm-Gg: AZFdTZfKUfMDCOzoxf+c26nw33dwhAbfR6tEnV4Nln+NKKA+flFu7vcRsQKH2nV/4Yd
	eo/3y7Te+pc0cX9XveeCEQhYPYpWwtjKW6smF2fJ0gsungHuenwS7bCBK7oZNjxtuNFqxkoy8uH
	LprDfBEFtdwhzNNTYj/RYWzuh1QjWMHFdPAI6+q1g3vswwkC8gTh0crqbunMzDpQ8AJem5rtoPc
	jkOMlfwOXkrBQ34asCzQgHPh2A05v+ciFQ2fiyCtlUDU6NZxusbDak5rojn+0mpoTNKQtO/76J0
	yOGiGG32YIFRvB83heo13rp/meUnOUC8iEJSa1h3y56fq1i3cmmdbPCc1L4+vq8R+Y9Zyvzlh7y
	QdjYq/rpZXHpp9VxGLvQCTdj3JTcYnT78Le3zNHikosvt4qCfon9gqDKI+byYVod6289reg==
X-Received: by 2002:ac8:428a:0:b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e4649b92amr115261931cf.4.1796636878822;
        Mon, 07 Dec 2026 01:47:58 -0800 (PST)
X-Received: by 2002:ac8:428a:0:b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e4649b92amr115261751cf.4.1796636878417;
        Mon, 07 Dec 2026 01:47:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b684145sm407138766b.64.2026.12.07.01.47.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:47:57 -0800 (PST)
Message-ID: <20538cac-3176-4565-aeb7-d192a0bba5a9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:47:54 +0100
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
Subject: Re: [PATCH v4 2/3] remoteproc: qcom_q6v5_mss: Publish socinfo for
 Pixel modems
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261203-modemsmem-v4-0-49279fa61909@ixit.cz>
 <20261203-modemsmem-v4-2-49279fa61909@ixit.cz>
 <eda7ad25-9679-4833-aecf-af7ebb75b04a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <eda7ad25-9679-4833-aecf-af7ebb75b04a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX2cn6jNYTOxGJ
 q+d5DzlgvFfP/xVT3aOcU+WzDwBQDyhcBB1IJZtfMcllWfkPaO3RFigmXhUPeS2gdI/EILj1pSP
 8iL+qsGuL8kFoRtz15PAGnXkyrYwoMNK0YWCkffIhnKCjyLC9fT3vEpGADowv6nYp0U7CbJaOFn
 V/ZL79hImUeszga5uAKMojCnFXx6zqOhie/kQAncotLtceZzh8E2lO/9QJMi0d7LRt4DrE2DEgH
 tf977YhsNLjROFVGajpLIDYQrSSN1edOrLCzav0igbAroK5sWsWZ5x9nbtpZk4djdhqbfTl4OUp
 1Hspjiw4PzR6dAIHVNW743hIUBnEvmu8x8s+U4CHY+OJrNzuYUxW+4c8CQKneGtFtoewbnLyKBy
 V6Y6HuQKul7jse1OPbFZuB8OEuH7vPqTJSnOLP1sK9aJF7J1X9QY2ilLV9je7lTp7+dq4bxG377
 IMulP9HXNzwCq1UNN/w==
X-Proofpoint-GUID: GJB1D4VXH064pHs71NZCiyFtwl7IGUAb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfXxCS+72QlaYYu
 +YO66bw/0HJK4ykSq+88BvXw9n7UTOk2HRgqmdK4IE+mx9KvyhGD+/iO2K+ggu7kdhRQAJnuR3d
 v7H+NK7REWUmedHEjU+N3Cp1oID0bd0=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b1680cf cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=rTznA8Z9N9hAOBmjs0sA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: GJB1D4VXH064pHs71NZCiyFtwl7IGUAb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070028

On 12/7/26 10:44 AM, Konrad Dybcio wrote:
> On 12/3/26 8:53 PM, David Heidelberg via B4 Relay wrote:
>> From: David Heidelberg <david@ixit.cz>
>>
>> The modem firmware on Google Pixel boards (Pixel 3 through Pixel 5a)
>> reads the SoC platform type, subtype and revision from the first
>> vendor-reserved SMEM item (item 134) when it boots, and refuses to
>> come up unless the application processor has filled it in.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

We may use a wmb() after the copy

Konrad
