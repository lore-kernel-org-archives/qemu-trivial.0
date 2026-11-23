Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4102A606A31A
	for <qemu-trivial@archiver.kernel.org>; Mon, 23 Nov 2026 14:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ixcd5ZiA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bU2N1I3X
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-trivial-bounces@nongnu.org>)
	id 1xVVBC-0002Al-Ls; Mon, 23 Nov 2026 09:38:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xVVAh-00024w-JC
 for qemu-trivial@nongnu.org; Mon, 23 Nov 2026 09:37:33 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xVVAf-0002Tw-DI
 for qemu-trivial@nongnu.org; Mon, 23 Nov 2026 09:37:31 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ANDKw8P693985
 for <qemu-trivial@nongnu.org>; Mon, 23 Nov 2026 14:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 l9Ecz6RAIJ5I6f55f1eBL9dPrn2qSggSrC0D4zG5oHc=; b=ixcd5ZiAlchRNA4i
 65sryq4o56uU3Ml9XQ8/dcKFcCpG9pSG2Ao6hgskSl+Pby4O5PdO+afi48EcceGE
 xBauRb8TfjlFPXvYNyFOUNmIMVJ83eMVrIuXodD5EbsOWlsJDrMuAaAEr2lb8iyS
 oH7hsPK2sV/wkRZxsBpcCD1Y6JyJUehPVIr4bPG9lFO/i36cNYIdCQHjOsr9owvs
 pZhSnjmRf+AF9kqyy7jMowKNkJXXcGF/kosuFbletADhDTG2CkO2bXZvEtW0luxw
 HYYKlvzZni0ym+wNcCMv08EeH7kt1SNrY01VhqREpE9GfFTpIY4mLQv8j9zkMDf0
 0h/UVA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com
 [209.85.221.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j4ma0rruh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-trivial@nongnu.org>; Mon, 23 Nov 2026 14:37:26 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id
 71dfb90a1353d-5ece56bfeadso2414458e0c.2
 for <qemu-trivial@nongnu.org>; Mon, 23 Nov 2026 06:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1795444645; x=1796049445; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=l9Ecz6RAIJ5I6f55f1eBL9dPrn2qSggSrC0D4zG5oHc=;
 b=bU2N1I3X3eE+RyBieR6PZFSYTRGp6bQwLYKCIvLZlFi8U/nWLd3nXpzdWSWPuk0sYu
 yroDHsR1vhjrCwgmFv03HPP08yLnFIe38i9x2Z45okkxRzMlov9Ab4ZPHxpphbEMvSlk
 0et3UNal30WKudFvySgsdzwjZOeTeCvLatUvjUPAnQOVytgAbHthbbnTncS4oMVyfXFy
 Y2cieksBqK1Wzc5DrCbKIUOW7C3PZOQumIPDNlsFUzrxywJV+aya4Cy2IDQZhA24hde6
 dANPAmvjLicaT+8Xq1qkL0E61E0X8V3X+KU47BO4sbOGdi06bMfz8kcdfuwO2DhQQwds
 aibQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795444645; x=1796049445;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=l9Ecz6RAIJ5I6f55f1eBL9dPrn2qSggSrC0D4zG5oHc=;
 b=2XaJE+eko6jYg/QfSMkqaGbrmgeMTktR143PDnEwOG8cwB0+g95S+Oj+7efUQd0pnn
 SKUJWsPW49slpVKJVXL9dkvlOUqvJwL4ajXB5WRapaJDOmeUTZNlHaX/Giv0/9uRrix1
 ug6JqH5enQdg9MexKg62djoyIAZjtwlsOvo3fJe0HB25I2gG3MoBrfWtzVRYtnafnd01
 FhgXVUV/Oq1drGfFwtn5A5YeNYhu7U5NeMx1a5T7wwIxeWPdupwLEDXpH4QsZR9l11rs
 9ubQ9okqty2XI8zisGALUJhZugTxBu34AkqQ2RR/1Co4im8vPfp9Hn0jWWvwbb9sBmSj
 zlUA==
X-Forwarded-Encrypted: i=1;
 AL+hErHkjZXxQ/+vSDh+4NWncQc0QORJdlhL3ckrvlNMsSXzDZ4DNfGjt5H/hN9LA/4nFdCKY19NNeX2URZt8Bw=@nongnu.org
X-Gm-Message-State: APuU4Z/+biNAjCvV0suKbJAZyb7szEsY/1hNoN4DI/VG8BZkksxcumcM
 VReF9jgWdhCxIYBcK2llH9kij1T1+3ePIrToMc8Z2P8zvkzTtwgZ63pQqy0Zx7bdFQLEVUiM6R4
 9yPmBM0oZekTIz6NLFCg5nuWaVc6AJskBd8e24g0wTmcqvGhtfklGM1LMUZVq
X-Gm-Gg: AZFdTZfH99WSOhQi66mcu5ud4eyDvnhAg3TvoAqi1r32vdo2k6HAXLLejpvS4lmI9M0
 3xQ5tPMDQKAnOhLLFJDmEfWbLxjxuU0RyOrZQV/C5VuwLg6CGl7ztHXwepfE227bHUvggMPaach
 29QY+Aav2NlqGdgmKBbndjONX29yk7vH5X+J98Uxcw2xX743RikdEGckTBCCgjxpBLzFKicz+hU
 /oqdOIdsEZu+3ae+AlkSJkaaGacaPPR/CKtTyeOhz3zDETp7MJgv5ZVOXsfvp1nfbcBHhTkP42N
 14bApRC4hujqfdA4rhfPa1Ev+N+wf70pSv909B/K0yfdFZSgTaJTZ1tSLyHi5U9iyBIKP7QQiMV
 rFoDWx3Fg/0IKwb8hmCKxNaUHHOS9LbIQBE+AzpzCg7xNI9XsRNsdd4Xvk+/BgLV2gimBv4MWXD
 cuRtQnYaU=
X-Received: by 2002:a05:6122:421c:b0:5ec:bdfa:8f56 with SMTP id
 71dfb90a1353d-5ee8aecd19cmr5403137e0c.11.1795444645461; 
 Mon, 23 Nov 2026 06:37:25 -0800 (PST)
X-Received: by 2002:a05:6122:421c:b0:5ec:bdfa:8f56 with SMTP id
 71dfb90a1353d-5ee8aecd19cmr5403111e0c.11.1795444644955; 
 Mon, 23 Nov 2026 06:37:24 -0800 (PST)
Received: from [192.168.69.234] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8960068fsm131363045e9.4.2026.11.23.06.37.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 23 Nov 2026 06:37:23 -0800 (PST)
Message-ID: <0bf650fd-f998-4211-90a7-824fcde9b361@oss.qualcomm.com>
Date: Mon, 23 Nov 2026 15:37:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] MAINTAINERS: update Daniel's entries to be consistent
Content-Language: en-US
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org, qemu-trivial@nongnu.org
References: <20261120182200.789086-1-alex.bennee@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261120182200.789086-1-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: l1xfDILASyRE4-I3GxibWARYJO7k8L3I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTIzMDA1OCBTYWx0ZWRfXycdtb0ymF8Vx
 sx7WiRqHYohWzVCSauZp+AklqXYU36R7BBnII+OP566lk+8N0adBzEfENtCxmKBpSaWvrtNHlrJ
 4OO1VrbyOcLVshaQGy4uwVBr3SXt+jE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTIzMDA1OCBTYWx0ZWRfXz8IB4AUaWL91
 viGvFpg0XOd276xot3XoWkMcdbETP2zMg1yGQNnwtFfyFr+YlN1XPC0OQQ6MyIc9L3iF13ue/BM
 BbVtagHQYVprB16wb8c7i0NvK9RfA0mP351PmpsGR8Gq9wmrmTja+Gv27IWzmzQfp18sLOqKJhk
 8L2Z9E9kM6z2ycZwUc4pgj0Z+FMUKskhp8pRFKI+KMFPEQd/FuXBKhSaDOmrCIQDk1PxV0SJghi
 9LD0znvg8qV0bWVTtkBcYEtVk5VqKkihtzphTkkfWLf65bCfUcw6v8E55MgZzcRC/e6+/YzD/i3
 pLjlbNgdehAe+wtDp5YWq3Lp5B7z1vBHKvxLgQGa8NJztV5a2G1IYIj/HOdDar7jbYF1RPg6QKG
 pJPxbRV3qvCOU741w871WYA3hWWENCzbWvG02wQeLh+Y0qoHG0tPiLe15hdk3ajMPRAB5TrXqpP
 IKSGF3t7rRkSW/NKvZw==
X-Authority-Analysis: v=2.4 cv=Yr+a1IYX c=1 sm=1 tr=0 ts=6b044fa6 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=20KFwNOVAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=HaSdnJhnJc2_BtW3-VIA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: l1xfDILASyRE4-I3GxibWARYJO7k8L3I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-23_03,2026-11-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0 suspectscore=0
 clxscore=1015 phishscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611230058
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-trivial@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-trivial.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-trivial>
List-Post: <mailto:qemu-trivial@nongnu.org>
List-Help: <mailto:qemu-trivial-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-trivial>,
 <mailto:qemu-trivial-request@nongnu.org?subject=subscribe>
Sender: qemu-trivial-bounces+qemu-trivial=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 20/11/26 19:22, Alex BennÃ©e wrote:
> When testing my get_maintainers.py I was shocked to see:
> 
>    ➜  ./scripts/get_maintainer.py --list-absent-maintainers-since "2 years ago"
>    Maintainer              Last Seen   Email(s)                        Subsystems
>    ------------------------------------------------------------------------------
>    ...
>    Daniel P. Berrange      2024-06-10  berrange@redhat.com             QOM, QDev, Seccomp, Cryptography, Buffers, I/O Channels, User authorization, Sockets, File monitor, Functional testing framework, Build system architecture, Meson, GIT submodules
> 
> Which is of course incorrect but tripped up by the fact we have been
> utf-8 clean for some time. There are some entries that are correct so
> fix up the rest in solidarity with my fellow utf-8 using hackers ;-)
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---
>   MAINTAINERS | 28 ++++++++++++++--------------
>   1 file changed, 14 insertions(+), 14 deletions(-)

Tested-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

